@echo off
echo Compiling the project...
if not exist "build\classes" mkdir build\classes
dir /s /b src\*.java > sources.txt
javac -Xlint:none -cp "lib/*" -d build\classes @sources.txt
if %errorlevel% neq 0 (
    echo Compilation failed! Please check errors.
    pause
    exit /b %errorlevel%
)
echo Launching Pharmacy Management System...
start javaw -cp "build\classes;lib\*" main.Login
