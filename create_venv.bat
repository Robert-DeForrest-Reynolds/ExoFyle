@echo off

py -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip
.venv\Scripts\python.exe -m pip install pyqt6

echo.
echo Finished creating .venv, and installing PyQt6 package.
