@echo off
title Create Desktop Shortcut

echo Creating desktop shortcut for School Management System...
echo.

REM Get the current directory
set "CURRENT_DIR=%~dp0"
set "DESKTOP_DIR=%USERPROFILE%\Desktop"
set "SHORTCUT_NAME=School Management System.lnk"

REM Create VBScript to create shortcut
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%TEMP%\CreateShortcut.vbs"
echo sLinkFile = "%DESKTOP_DIR%\%SHORTCUT_NAME%" >> "%TEMP%\CreateShortcut.vbs"
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> "%TEMP%\CreateShortcut.vbs"
echo oLink.TargetPath = "%CURRENT_DIR%preview.vbs" >> "%TEMP%\CreateShortcut.vbs"
echo oLink.WorkingDirectory = "%CURRENT_DIR%" >> "%TEMP%\CreateShortcut.vbs"
echo oLink.Description = "School Management System - Admin Portal" >> "%TEMP%\CreateShortcut.vbs"
echo oLink.IconLocation = "%CURRENT_DIR%preview.vbs,0" >> "%TEMP%\CreateShortcut.vbs"
echo oLink.Save >> "%TEMP%\CreateShortcut.vbs"

REM Run the VBScript
cscript //nologo "%TEMP%\CreateShortcut.vbs"

REM Clean up
del "%TEMP%\CreateShortcut.vbs"

echo.
echo ========================================
echo    Shortcut Created Successfully!
echo ========================================
echo.
echo A shortcut has been created on your desktop:
echo   "%SHORTCUT_NAME%"
echo.
echo You can now double-click this shortcut to:
echo   1. Start the development server
echo   2. Open the admin portal
echo   3. Access your school management system
echo.
echo The shortcut will:
echo   - Check for Node.js and MongoDB
echo   - Install dependencies if needed
echo   - Initialize the database
echo   - Start the server
echo   - Open the admin portal in your browser
echo.
pause 