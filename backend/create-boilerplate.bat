@echo off
color 0A
title RFID Boilerplate Creator
cls

echo.
echo =========================================================
echo   RFID Attendance System - Boilerplate Creator
echo =========================================================
echo.
echo  This will create a clean, generic boilerplate copy
echo  of your RFID Attendance System.
echo.
echo  What will happen:
echo  [+] Copy backend and frontend projects
echo  [+] Remove all school-specific branding
echo  [+] Remove 90+ documentation files
echo  [+] Create professional README files
echo  [+] Make it ready for GitHub
echo.
echo  Your original projects will NOT be modified!
echo.
echo  Time required: 1-2 minutes
echo.
echo =========================================================
echo.
pause

cls
echo.
echo =========================================================
echo   Starting Boilerplate Creation...
echo =========================================================
echo.
echo  Please wait while the script processes your files...
echo.

REM Check if PowerShell script exists
if not exist "%~dp0create-boilerplate.ps1" (
    echo.
    echo [ERROR] PowerShell script not found!
    echo.
    echo Expected location: %~dp0create-boilerplate.ps1
    echo.
    echo Please ensure create-boilerplate.ps1 is in the same folder.
    echo.
    pause
    exit /b 1
)

REM Run the PowerShell script
PowerShell -ExecutionPolicy Bypass -File "%~dp0create-boilerplate.ps1"

REM Check if PowerShell script ran successfully
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Script encountered an error!
    echo.
    echo Please check the error messages above.
    echo.
    echo For help, see: CREATE_BOILERPLATE_GUIDE.md
    echo.
    pause
    exit /b 1
)

cls
echo.
echo =========================================================
echo   SUCCESS! Boilerplate Created Successfully!
echo =========================================================
echo.
echo  Your boilerplate has been created at:
echo  C:\Users\johne\OneDrive\Desktop\RFID-ATTENDANCE-BOILERPLATE
echo.
echo  What was created:
echo  [+] backend/   - Clean backend code
echo  [+] frontend/  - Clean frontend code
echo  [+] README.md  - Professional documentation
echo  [+] .gitignore - Git configuration
echo.
echo  Your original projects are safe and untouched!
echo.
echo =========================================================
echo.
echo  NEXT STEPS:
echo.
echo  1. Test locally (optional):
echo     cd RFID-ATTENDANCE-BOILERPLATE
echo     See BOILERPLATE_CHECKLIST.md for testing steps
echo.
echo  2. Push to GitHub:
echo     - Create new repo on GitHub
echo     - Follow steps in QUICK_START_BOILERPLATE.md
echo.
echo  3. Share with professor:
echo     - Send them the GitHub repository link
echo.
echo =========================================================
echo.
echo  For detailed instructions, see:
echo  - QUICK_START_BOILERPLATE.md (5-minute guide)
echo  - START_HERE_BOILERPLATE.md (overview)
echo.
pause

exit /b 0
