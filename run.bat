@echo off
REM ==========================================================
REM  run.bat  -  Compiles and runs the Eye Hospital app
REM              (Windows version)
REM ==========================================================
REM  Usage: double-click this file, or run it from cmd.exe
REM ==========================================================

echo Compiling Java source files...
if not exist out mkdir out
dir /s /b src\*.java > sources.txt
javac -cp "lib\sqlite-jdbc.jar" -d out @sources.txt

if %errorlevel% neq 0 (
    echo.
    echo Compilation failed. Please check the error messages above.
    pause
    exit /b 1
)

echo Compilation successful. Starting application...
java -cp "out;lib\sqlite-jdbc.jar" com.eyehospital.Main

pause
