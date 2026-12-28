$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$sourceRoot = Join-Path $repoRoot "Resources"
$outputRoot = Join-Path $repoRoot "Build\IconPatches"
$workRoot = Join-Path $env:RUNNER_TEMP "TenBlue-ResourceHacker"
$rh = Join-Path $env:RUNNER_TEMP "ResourceHacker\ResourceHacker.exe"

if (-not (Test-Path $rh)) { throw "ResourceHacker.exe was not found at $rh" }
if (-not (Test-Path $sourceRoot)) { throw "Resources folder was not found." }

Remove-Item $outputRoot -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $workRoot -Recurse -Force -ErrorAction SilentlyContinue
New-Item $outputRoot -ItemType Directory -Force | Out-Null
New-Item $workRoot -ItemType Directory -Force | Out-Null

$manifest = [System.Collections.Generic.List[object]]::new()
$resFiles = Get-ChildItem $sourceRoot -Recurse -File -Filter "*.res" | Sort-Object FullName

foreach ($res in $resFiles) {
    $relative = [IO.Path]::GetRelativePath($sourceRoot, $res.FullName)
    $relativeDir = Split-Path $relative -Parent
    $stem = [IO.Path]::GetFileNameWithoutExtension($res.Name)
    $safeStem = $stem -replace '[^\w.-]', '_'
    $workDir = Join-Path $workRoot (Join-Path $relativeDir $safeStem)
    $patchDir = Join-Path $outputRoot (Join-Path $relativeDir $safeStem)
    New-Item $workDir -ItemType Directory -Force | Out-Null
    New-Item $patchDir -ItemType Directory -Force | Out-Null

    if ($res.Length -eq 0) {
        $manifest.Add([pscustomobject]@{
            SourceRes = $relative; PatchRes = ""; IconGroups = 0; Status = "Skipped: empty file"
        })
        continue
    }

    $rcFile = Join-Path $workDir "$safeStem.icons.rc"
    $extractLog = Join-Path $workDir "extract.log"
    $patchFile = Join-Path $patchDir "$safeStem.icons.res"
    $compileLog = Join-Path $workDir "compile.log"

    try {
        & $rh -open $res.FullName -save $rcFile -action extract -mask "ICONGROUP,," -log $extractLog
        if ($LASTEXITCODE -ne 0) { throw "Resource Hacker extraction returned exit code $LASTEXITCODE" }
        if (-not (Test-Path $rcFile) -or (Get-Item $rcFile).Length -eq 0) {
            $manifest.Add([pscustomobject]@{
                SourceRes = $relative; PatchRes = ""; IconGroups = 0; Status = "No ICONGROUP resources exported"
            })
            continue
        }

        # Resource Hacker's decompiled RC keeps the original group identifiers.
        # Its referenced ICO payloads stay beside the RC during compilation.
        Copy-Item (Join-Path $workDir "*") $patchDir -Recurse -Force
        Push-Location $workDir
        try {
            & $rh -open $rcFile -save $patchFile -action compile -log $compileLog
            if ($LASTEXITCODE -ne 0) { throw "Resource Hacker compile returned exit code $LASTEXITCODE" }
        }
        finally {
            Pop-Location
        }
        if (-not (Test-Path $patchFile) -or (Get-Item $patchFile).Length -eq 0) {
            throw "Resource Hacker did not produce a non-empty patch RES."
        }

        $rcText = Get-Content $rcFile -Raw
        $groupCount = ([regex]::Matches($rcText, '(?im)^\s*(?:"[^"]+"|\d+)\s+ICON\s+')).Count
        $manifest.Add([pscustomobject]@{
            SourceRes = $relative
            PatchRes = [IO.Path]::GetRelativePath($repoRoot, $patchFile).Replace('\','/')
            IconGroups = $groupCount
            Status = "Built"
        })
    }
    catch {
        $manifest.Add([pscustomobject]@{
            SourceRes = $relative; PatchRes = ""; IconGroups = 0; Status = "ERROR: $($_.Exception.Message)"
        })
        Write-Error "Failed processing $relative : $_" -ErrorAction Continue
    }
}

$manifestPath = Join-Path $outputRoot "manifest.csv"
$manifest | Export-Csv $manifestPath -NoTypeInformation -Encoding utf8

$errors = @($manifest | Where-Object { $_.Status -like "ERROR:*" })
$built = @($manifest | Where-Object { $_.Status -eq "Built" })
Write-Host "RES files scanned: $($resFiles.Count)"
Write-Host "Icon patch RES files built: $($built.Count)"
Write-Host "Errors: $($errors.Count)"
if ($built.Count -eq 0) { throw "No icon patch RES files were built. Check Resource Hacker logs." }
if ($errors.Count -gt 0) { throw "$($errors.Count) source RES file(s) failed. See manifest and logs." }
