@echo off
REM ==========================================================
REM  Start JARVIS with Telegram switched on
REM  Double-click this file to start. Keep the window open
REM  (minimise it, don't close it) while you use Telegram.
REM ==========================================================

REM  STEP 1: Change the path below to your agent's folder.
set "JARVIS_FOLDER=C:\Users\YourName\job-agent"

title JARVIS - Telegram

if not exist "%JARVIS_FOLDER%" (
    echo Could not find the folder: %JARVIS_FOLDER%
    echo Open this file in Notepad and fix the JARVIS_FOLDER line.
    pause
    exit /b 1
)

where claude >nul 2>nul
if errorlevel 1 (
    echo Claude Code is not installed. See docs\SETUP.md, Part 3.
    pause
    exit /b 1
)

where bun >nul 2>nul
if errorlevel 1 (
    echo Bun is not installed. See docs\SETUP.md, Part 2.
    pause
    exit /b 1
)

cd /d "%JARVIS_FOLDER%"
echo Starting JARVIS with Telegram...
echo Keep this window open. Minimise it, but do not close it.
echo.
claude --channels plugin:telegram@claude-plugins-official
pause
