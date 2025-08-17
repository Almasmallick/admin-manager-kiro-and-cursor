@echo off
title School Management System - Admin Portal
color 0A

echo.
echo ========================================
echo    SCHOOL MANAGEMENT SYSTEM
echo    Admin Portal Launcher
echo ========================================
echo.
echo Starting the application...
echo.

REM ===================================
REM Step 1: Check Node.js
REM ===================================
echo [1/4] Checking for Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Node.js is not installed or not in your system's PATH.
    echo Please install the LTS version from https://nodejs.org/
    echo.
    pause
    exit /b 1
)
node --version
echo Node.js found.
echo.


REM ===================================
REM Step 2: Install Dependencies
REM ===================================
echo [2/4] Checking for dependencies (node_modules)...
if not exist "node_modules" (
    echo.
    echo 'node_modules' folder not found. Installing dependencies...
    echo This may take a few minutes.
    echo.
    npm install
    if %errorlevel% neq 0 (
        echo.
        echo ERROR: Failed to install dependencies. Check your internet connection.
        echo.
        pause
        exit /b 1
    )
    echo Dependencies installed.
) else (
    echo Dependencies already installed.
)
echo.

REM ===================================
REM Step 3: Initialize Database
REM ===================================
echo [3/4] Ensuring database is initialized...
call npm run init-db
echo Database initialization check complete.
echo.


REM ===================================
REM Step 4: Start the Server
REM ===================================
echo [4/4] Starting the development server...
echo.
echo ===================================================================
echo   🚀 Your application is starting!
echo.
echo   URL: http://localhost:5000/admin/login
echo.
echo   The server log will be displayed below.
echo   If the server starts successfully, you will see:
echo   "Connected to MongoDB successfully" and "serving on port 5000"
echo.
echo   Press CTRL+C in this window to stop the server.
echo ===================================================================
echo.

REM Start the development server
npm run dev

pause 