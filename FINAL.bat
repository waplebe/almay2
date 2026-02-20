@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo FINAL PUSH - Almay2 to GitHub
echo ========================================
echo.

echo [1] Git init...
call git init
echo.

echo [2] Adding files...
call git add .
echo.

echo [3] Committing...
call git commit -m "Almay2 v2: SIMBIOZ full TZ" --allow-empty
echo.

echo [4] Setting branch to main...
call git branch -M main
echo.

echo [5] Setting remote...
call git remote remove origin 2>nul
call git remote add origin https://github.com/waplebe/almay2.git
echo.

echo [6] Creating repo on GitHub (if not exists)...
call gh repo create almay2 --public --description "SIMBIOZ Almay2" --confirm 2>nul
if errorlevel 1 echo Repo might already exist or gh not available
echo.

echo [7] Pushing to GitHub...
call git push -u origin main
echo.

echo ========================================
echo Check: https://github.com/waplebe/almay2
echo ========================================
pause
