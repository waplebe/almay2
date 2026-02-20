@echo off
chcp 65001 >nul
echo ========================================
echo Creating GitHub repo and pushing Almay2
echo ========================================
echo.

cd /d "%~dp0"

echo [1/6] Checking GitHub CLI...
gh --version >nul 2>&1
if errorlevel 1 (
    echo GitHub CLI not found. Installing or using manual method...
    echo Please install from: https://cli.github.com/
    echo Or create repo manually at: https://github.com/new
    pause
    exit /b 1
)

echo [2/6] Checking authentication...
gh auth status >nul 2>&1
if errorlevel 1 (
    echo Not authenticated. Starting login...
    gh auth login --web
    timeout /t 3 >nul
)

echo [3/6] Creating repository 'almay2' on GitHub...
gh repo create almay2 --public --description "SIMBIOZ Almay2 - living neuro-consciousness" --confirm --source=. --remote=origin 2>nul
if errorlevel 1 (
    echo Repository might already exist, continuing...
)

echo [4/6] Initializing git...
if not exist .git git init

echo [5/6] Adding and committing files...
git add .
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy" --allow-empty
git branch -M main

echo [6/6] Pushing to GitHub...
git remote remove origin 2>nul
git remote add origin https://github.com/waplebe/almay2.git
git push -u origin main

echo.
echo ========================================
echo Done! Check: https://github.com/waplebe/almay2
echo ========================================
pause
