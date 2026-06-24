@ECHO off

for /f "tokens=1,* delims=:=" %%A in (Scripts\Makefile) do (
    if /i "%%A"=="VERSION" set "VERSION=%%B"
)

for /f "tokens=1-4 delims=." %%A in ("%VERSION%") do (
    set /a MAJOR=%%A
    set /a MINOR=%%B
    set /a PATCH=%%C
    set /a BUILD=%%D
)

if "%~1"=="" (
    set /a BUILD+=1
) else (
    if "%~1"=="major" (
        set /a MAJOR+=1
        set /a BUILD=0
    ) else if "%~1"=="minor" (
        set /a MINOR+=1
        set /a BUILD=0
    ) else if "%~1"=="patch" (
        set /a PATCH+=1
        set /a BUILD=0
    ) else (
        ECHO Wrongful symbol.
        exit /b 1
    )
)

set "VERSION=%MAJOR%.%MINOR%.%PATCH%.%BUILD%"

ECHO %VERSION%

>Scripts\Makefile_ ECHO VERSION:=%VERSION%

for /f "usebackq skip=1 delims=" %%A in ("Scripts\Makefile") do (
    >>Scripts\Makefile_ ECHO %%A
)

move /y Scripts\Makefile_ Scripts\Makefile >nul