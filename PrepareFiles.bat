setlocal enabledelayedexpansion

for /R "Resources\" /D %%D in (*) do (
	if "%%~nxD"=="en-US" ren "%%D" %1
)

for /R "Resources\" %%F in (*) do (
	set "file=%%F" & set "file=!file:.res=!"
	set "file=!file:%CD%\Resources=%SYSTEMDRIVE%!"
	set "check=!file:.skip=!" & set "delete=0"
	if exist "%%~dpF\%1\%%~nF.mui.res" set "delete=1"
	if not exist "!check!" set "delete=1"
	SignTool.exe verify /pa "!check!"
	if !ERRORLEVEL! EQU 0 set "delete=1"
	if %%~zF EQU 0 set "delete=1"
	if !delete! EQU 0 (
		if "!file:~-4!"=="skip" (
			ren "%%F" %%~nF.res
		) else (
			if "!file:~-3!"=="cpl" (
				set "prop=%%~nF.dll"
				set "prop=!prop:.cpl=!"
				copy "!file!" "%TEMP%\!prop!"
				ResHacker.exe -addskip "%%F", "%%F", "%TEMP%\!prop!", IconGroup, ,
				del "%TEMP%\!prop!"
			) else (
				if "!file:~-3!"=="mui" (
					set "file=!file:\%1=!"
					set "file=!file:.mui=!"
				)
			ResHacker.exe -addskip "%%F", "%%F", "!file!", IconGroup, ,
			)
		)
		set "backup=%%~dpF"
		set "backup=!backup:Resources=Backup!"
		mkdir "!backup!" & copy "!check!" "!backup!"
	) else (
		del "%%F"
	)
)

endlocal