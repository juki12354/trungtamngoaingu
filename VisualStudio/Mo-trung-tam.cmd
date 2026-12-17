@echo off
setlocal
cd /d "%~dp0"
curl.exe -fsS -o NUL --max-time 5 http://localhost:5286/khoa-hoc/100 2>NUL
if not errorlevel 1 (
  start "" "http://localhost:5286/"
  exit /b 0
)
echo http://localhost:5286/
dotnet run --project VinhLanguages --launch-profile VinhLanguages
if errorlevel 1 pause
