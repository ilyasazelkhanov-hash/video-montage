@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem install.cmd project        makes the current folder a video project for Claude Code, Codex and Antigravity
rem install.cmd codex^|claude^|cursor^|claude-desktop [studio]        connects one app for all folders
set "client=%~1"
if not defined client set "client=project"
if not defined VM_PROJECT set "VM_PROJECT=%CD%"
set "release=v0.9.2"
set "root=%USERPROFILE%\.video-montage"
if defined VM_ROOT set "root=%VM_ROOT%"
set "dir=%root%\%release%-x64"
set "base=https://github.com/eugeneware/ffmpeg-static/releases/download/b6.1.1"
if /i "%client%"=="project" set "VIDEO_MCP_WORKSPACE=%VM_PROJECT%"
if exist "%dir%\run.cjs" goto setup
echo [1/4] Downloading Video Montage...
set "stage=%root%\.install-%RANDOM%-%RANDOM%"
mkdir "%stage%\app" || exit /b 1
if defined VM_PACKAGE copy /y "%VM_PACKAGE%" "%stage%\package.zip.part" >nul
call :fetch "https://github.com/ilyasazelkhanov-hash/video-montage/releases/download/%release%/video-montage-windows-x64.zip" "%stage%\package.zip" "a9cc7f3adc0e17ea58cf3953a62d4747bfd0d32ae06b430c942dca299612ecea" || exit /b 1
"%SystemRoot%\System32\tar.exe" -xf "%stage%\package.zip" -C "%stage%\app" || exit /b 1
move "%stage%\app" "%dir%" >nul || exit /b 1
del "%stage%\package.zip"
rmdir "%stage%"
:setup
pushd "%dir%" || exit /b 1
echo [2/4] Checking video tools...
.\node.exe run.cjs setup >setup.log 2>&1
if not errorlevel 1 goto registered
findstr /L /C:"Install FFmpeg with libass" setup.log >nul
if errorlevel 1 goto failed
echo       Downloading portable FFmpeg and FFprobe...
if not exist media-tools mkdir media-tools
call :fetch "%base%/ffmpeg-win32-x64" "media-tools\ffmpeg.exe" "04e1307997530f9cf2fe35cba2ca7e8875ca91da02f89d6c7243df819c94ad00" || goto failed
call :fetch "%base%/ffprobe-win32-x64" "media-tools\ffprobe.exe" "3a7e2dc003dc2cd1472827e4c7c4f056ae1ae0ae7c5bbc580c99b49827351ba4" || goto failed
.\node.exe run.cjs setup >setup.log 2>&1 || goto failed
:registered
if /i "%client%"=="project" goto project
type setup.log
echo Installed in "%dir%"
if /i "%~2"=="studio" (
  .\node.exe run.cjs studio-setup
  if errorlevel 1 goto failed
)
if /i not "%client%"=="setup" .\node.exe run.cjs connect "%client%"
set "rc=%errorlevel%"
popd
exit /b %rc%
:project
echo [3/4] Preparing the project folder...
echo [4/4] Opening the studio panel, the film studio goes on downloading in the background...
.\node.exe run.cjs project --start
set "rc=%errorlevel%"
popd
exit /b %rc%
:failed
type setup.log
popd
exit /b 1
:fetch
set "VM_OUT=%~2"
set "VM_SHA=%~3"
if not exist "%VM_OUT%.part" curl.exe --proto "=https" --proto-redir "=https" --retry 3 -fsSL "%~1" -o "%VM_OUT%.part" || exit /b 1
rem certutil is part of Windows and needs no PowerShell modules, which break when started from PowerShell 7
"%SystemRoot%\System32\certutil.exe" -hashfile "%VM_OUT%.part" SHA256 | "%SystemRoot%\System32\findstr.exe" /I /X /C:"%VM_SHA%" >nul
if errorlevel 1 (
  del "%VM_OUT%.part"
  echo Invalid SHA256
  exit /b 1
)
move /Y "%VM_OUT%.part" "%VM_OUT%" >nul || exit /b 1
exit /b 0
