$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$outputRoot = Join-Path $repoRoot "Build\IconPatches"
$workRoot = Join-Path $env:RUNNER_TEMP "TenBlue-ResourceHacker"
$rh = $env:RESOURCE_HACKER_EXE

if (-not (Test-Path $rh)) { throw "ResourceHacker.exe was not found at $rh" }

Remove-Item $outputRoot -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $workRoot -Recurse -Force -ErrorAction SilentlyContinue
New-Item $outputRoot -ItemType Directory -Force | Out-Null
New-Item $workRoot -ItemType Directory -Force | Out-Null

$manifest = [System.Collections.Generic.List[object]]::new()
$resFiles = Get-ChildItem $repoRoot -Recurse -File -Filter "*.res" |
    Where-Object { $_.FullName -notlike "$outputRoot*" -and $_.FullName -notmatch '[\\/]\.git[\\/]' } |
    Sort-Object FullName

foreach ($res in $resFiles) {
    $relative = [IO.Path]::GetRelativePath($repoRoot, $res.FullName)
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

    # Resource Hacker writes ExtractedResources.rc and its ICO payloads into the save directory.
    $rcFile = Join-Path $workDir "ExtractedResources.rc"
    $extractLog = Join-Path $workDir "extract.log"
    $patchFile = Join-Path $patchDir "$safeStem.icons.res"
    $compileLog = Join-Path $workDir "compile.log"

    try {
        $extractArgs = "-open `"$($res.FullName)`" -save `"$workDir`" -action extract -mask `"ICONGROUP,,`" -log `"$extractLog`""
        $extractProcess = Start-Process -FilePath $rh -ArgumentList $extractArgs -Wait -PassThru
        if ($extractProcess.ExitCode -ne 0) { throw "Resource Hacker extraction returned exit code $($extractProcess.ExitCode)" }
        if (-not (Test-Path $rcFile) -or (Get-Item $rcFile).Length -eq 0) {
            $manifest.Add([pscustomobject]@{
                SourceRes = $relative; PatchRes = ""; IconGroups = 0; Status = "No ICONGROUP resources exported"
            })
            continue
        }

        # Keep the RC and referenced ICO files together while compiling the icon-only RES.
        Push-Location $workDir
        try {
            $compileArgs = "-open `"$rcFile`" -save `"$patchFile`" -action compile -log `"$compileLog`""
            $compileProcess = Start-Process -FilePath $rh -ArgumentList $compileArgs -Wait -PassThru
            if ($compileProcess.ExitCode -ne 0) { throw "Resource Hacker compile returned exit code $($compileProcess.ExitCode)" }
        }
        finally {
            Pop-Location
        }
        if (-not (Test-Path $patchFile) -or (Get-Item $patchFile).Length -eq 0) {
            throw "Resource Hacker did not produce a non-empty patch RES."
        }

        $rcText = Get-Content $rcFile -Raw
        $groupCount = ([regex]::Matches($rcText, '(?im)^\s*\S+\s+ICON\s+')).Count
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
