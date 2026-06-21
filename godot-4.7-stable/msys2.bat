@ECHO off
setlocal

ECHO Downloading msys-x86_64 self-extracting archive

set "ENVIRONMENT=%~1"
@REM Default to ucrt64 if no environment given
if "%ENVIRONMENT%"=="" (
    ECHO No environment provided, defaulting to mingw64
    set "ENVIRONMENT=mingw64"
)

if /i "%ENVIRONMENT%"=="ucrt64" (
    set "PACKAGE=mingw-w64-ucrt-x86_64-clang"
) else if /i "%ENVIRONMENT%"=="mingw64" (
    set "PACKAGE=mingw-w64-x86_64-clang"
) else if /i "%ENVIRONMENT%"=="clang64" (
    set "PACKAGE=mingw-w64-clang-x86_64-clang"
) else (
    ECHO Error: Unknown MSYS2 environment: %ENVIRONMENT%
    ECHO Valid options: ucrt64, mingw64, clang64.
    exit /b 1
)


set "START_TIME=%TIME%"
set "INSTALLER=msys2-base-x86_64-20260322.sfx.exe"
set "URL=https://github.com/msys2/msys2-installer/releases/download/2026-03-22/%INSTALLER%"


if not exist "msys64" (
    ECHO No MSYS2 detected, installing now.

    set "EXPECTED_SHA256=6fe0cc8154132040e034ff4daface2a4163a9d1f6ebaaa1133394bff460bd5cf"
    set "ACTUAL_SHA256="
    cmd /c "curl -LO %URL%"
    if errorlevel 1 (
        ECHO Error: Failed to download MSYS2 installer. Probably just try again.
        exit /b 1
    )

    ECHO ---

    ECHO Verifying SHA256 of MSYS2 installer
    for /f "skip=1 tokens=*" %%A in ('certutil -hashfile "%INSTALLER%" SHA256') do (
        if not defined ACTUAL_SHA256 set "ACTUAL_SHA256=%%A"
    )
    if /i "%ACTUAL_SHA256%"=="%EXPECTED_SHA256%" (
        ECHO SHA256 valid.
    ) else (
        ECHO SHA256 mismatch.
        exit /b 1
    )
    ECHO Expected SHA: %EXPECTED_SHA256%
    ECHO Actual SHA:   %ACTUAL_SHA256%

    ECHO ---

    ECHO Running MSYS2 Installer
    %INSTALLER%
    if errorlevel 1 (
        ECHO Error: MSYS2 installer failed.
        exit /b 1
    )


    ECHO Removing MSYS2 Installer
    del %INSTALLER%

) else (
    ECHO Existing MSYS2 detected. Installing necessary compilers and dependencies.
)

ECHO ---

ECHO Run MSYS2 for First-Run Initialization
call msys64\usr\bin\bash -lc "exit"
if errorlevel 1 (
    ECHO Error: MSYS2 first-run initialization failed.
    exit /b 1
)

ECHO ---

ECHO Run %ENVIRONMENT% for Package Updating
call msys64\msys2_shell.cmd -defterm -no-start -ucrt64 -c "pacman -Syu --noconfirm"
if errorlevel 1 (
    ECHO Error: MSYS2 package update failed.
    exit /b 1
)

ECHO ---

ECHO Run %ENVIRONMENT% and install clang.
call msys64\msys2_shell.cmd -defterm -no-start -%ENVIRONMENT% -c "pacman -S --noconfirm --needed %PACKAGE% make"
if errorlevel 1 (
    ECHO Error: Failed to install %PACKAGE%'s Clang.
    exit /b 1
)

ECHO ---

ECHO Run %ENVIRONMENT% and check clang
call msys64\msys2_shell.cmd -defterm -no-start -%ENVIRONMENT% -c "clang --version && clang++ --version"
if errorlevel 1 (
    ECHO Error: Clang check failed.
    exit /b 1
)

ECHO ---

ECHO Started:  %START_TIME%
ECHO Finished: %TIME%

ECHO Successfully installed %PACKAGE% to %ENVIRONMENT%