@echo off
setlocal EnableExtensions

rem Copy this launcher to the USB LASTBOOK root beside App and LastbookData.
rem No fixed drive letter. This is a launcher template, not a packaged app.

set "ROOT=%~dp0"
set "DATA=%ROOT%LastbookData"
set "EXE=%ROOT%App\Lastbook.exe"

if not exist "%EXE%" if exist "%ROOT%App\Lastbook\Lastbook.exe" (
  set "EXE=%ROOT%App\Lastbook\Lastbook.exe"
)

if not exist "%DATA%\library-data\catalog.json" (
  echo [Lastbook Portable] ERROR: Library catalog not found.
  echo Expected: "%DATA%\library-data\catalog.json"
  pause
  exit /b 2
)

if not exist "%EXE%" (
  echo [Lastbook Portable] ERROR: Portable app not found.
  echo Expected: "%ROOT%App\Lastbook.exe"
  echo Build and copy the app first. See portable\README.ru.md in the repo.
  pause
  exit /b 3
)

set "LASTBOOK_DATA=%DATA%"
"%EXE%" --data "%DATA%"
set "RETURN_CODE=%ERRORLEVEL%"

if not "%RETURN_CODE%"=="0" (
  echo [Lastbook Portable] App exited with code %RETURN_CODE%.
  pause
)
exit /b %RETURN_CODE%
