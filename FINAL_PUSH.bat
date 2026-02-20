@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Pushing Almay2 to GitHub ===
echo.
echo Step 1: Initializing...
git init
echo.
echo Step 2: Adding files...
git add .
echo.
echo Step 3: Committing...
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy" --allow-empty
echo.
echo Step 4: Setting branch...
git branch -M main
echo.
echo Step 5: Setting remote...
git remote remove origin 2>nul
git remote add origin https://github.com/waplebe/almay2.git
echo.
echo Step 6: Pushing to GitHub...
echo (You may need to enter GitHub username and password/token)
git push -u origin main
echo.
echo === Done ===
echo Check https://github.com/waplebe/almay2
pause
