ie4uinit.exe -show
ie4uinit.exe -ClearIconCache

taskkill /IM explorer.exe /F

cd /D "%LocalAppData%"

takeown /F IconCache.db
icacls IconCache.db /grant:r Administrators:F /C
icacls IconCache.db /grant:r "%username%":F /C

attrib -r -a -s -h IconCache.db
del IconCache.db

cd /D "%LocalAppData%\Microsoft\Windows\Explorer"

takeown /F *cache_*.db
icacls *cache_*.db /grant:r Administrators:F /C
icacls *cache_*.db /grant:r "%username%":F /C

attrib -r -a -s -h *cache_*.db
del *cache_*.db

start explorer.exe