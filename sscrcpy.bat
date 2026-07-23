@echo off
setlocal enabledelayedexpansion

:: 1. Find all connected devices and store them in "pseudo-array" variables
set i=0
for /f "skip=1 tokens=1" %%a in ('adb devices') do (
    set "dev_!i!=%%a"
    set /a i+=1
)

:: 2. Check if any devices were found
if %i%==0 (
    echo No devices found.
    exit /b
)

:: 3. If only one device is found, skip the menu
if %i%==1 (
    set selected=%dev_0%
    goto :execute
)

:: 4. List devices and ask for selection
echo Multiple devices found:
set /a last_idx=%i%-1
for /l %%j in (0,1,%last_idx%) do (
    echo [%%j] !dev_%%j!
)

set /p choice="Select device number (default 0): "
if "%choice%"=="" set choice=0

:: Assign the serial based on the choice
set selected=!dev_%choice%!

:execute
echo Executing: scrcpy -s %selected% %*
scrcpy.exe -s %selected% --no-audio %*
