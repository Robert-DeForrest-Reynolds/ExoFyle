@ECHO off
setlocal
call Scripts\bump.bat %*
if errorlevel 1 (
    exit /b 1
)
set "W64DEVKIT_PATH=C:\Users\rldre\Work\Repos\ExoFyle\ThirdParty\w64devkit"
set "PATH=%W64DEVKIT_PATH%\bin;%PATH%"
ECHO %CD%
cd Scripts
make
..\Builds\ExoFyle.exe
endlocal
