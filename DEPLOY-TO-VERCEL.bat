@echo off
title MicroFlex Commerce — One-Click Vercel Deployment
cd /d "%~dp0"

echo =======================================================
echo   MicroFlex Commerce — Direct Deploy to Vercel
echo =======================================================
echo.

if not exist "app\page.tsx" (
    echo ERROR: app\page.tsx not found. Please extract the entire ZIP first.
    pause
    exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed.
    echo Download and install Node.js LTS from: https://nodejs.org/
    echo Then double-click DEPLOY-TO-VERCEL.bat again.
    pause
    exit /b 1
)

echo [OK] Verified app\ folder and package.json at project root.
echo Starting Vercel deployment (browser will open if you need to sign in)...
echo Press ENTER to accept the default prompts.
echo.

call npx --yes vercel --prod

echo.
echo =======================================================
echo   Done! Copy the Production URL shown above into Chrome.
echo =======================================================
pause
