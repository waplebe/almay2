@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo PUSHING ALMAY2 TO GITHUB
echo ========================================
echo.

echo [1] Configuring git user...
git config user.email "bookf@example.com"
git config user.name "bookf"
echo Done.
echo.

echo [2] Checking git status...
git status
echo.

echo [3] Adding all files...
git add .
echo Done.
echo.

echo [4] Files in staging area:
git status --short
echo.

echo [5] Committing...
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy"
echo Done.
echo.

echo [6] Checking commit...
git log --oneline -1
echo.

echo [7] Setting branch to main...
git branch -M main
echo Done.
echo.

echo [8] Setting remote...
git remote remove origin 2>nul
git remote add origin https://github.com/waplebe/almay2.git
git remote -v
echo.

echo [9] PUSHING TO GITHUB...
git push -u origin main
echo.

echo ========================================
echo Check: https://github.com/waplebe/almay2
echo ========================================
pause
