@echo off 
setlocal 
set "W64DEVKIT_PATH=C:\Users\rldre\Work\Repos\ExoFyle\ThirdParty\w64devkit" 
set "PATH=%W64DEVKIT_PATH%\bin;%PATH%" 
ECHO %CD% 
make
endlocal 
