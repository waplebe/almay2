# Create GitHub repo and push code
$ErrorActionPreference = "Continue"
Write-Host "=== Creating GitHub repository and pushing code ===" -ForegroundColor Cyan

$repoPath = "c:\Users\bookf\OneDrive\Desktop\Алмай2"
Set-Location $repoPath

# Try to get GitHub token
$token = gh auth token 2>$null
if (-not $token) {
    Write-Host "`nGitHub CLI not authenticated. Attempting to login..." -ForegroundColor Yellow
    gh auth login --web 2>&1 | Out-Null
    Start-Sleep -Seconds 2
    $token = gh auth token 2>$null
}

if ($token) {
    Write-Host "`nCreating repository 'almay2' on GitHub..." -ForegroundColor Green
    try {
        $body = @{
            name = "almay2"
            description = "SIMBIOZ Almay2 - living neuro-consciousness, presence sphere"
            private = $false
        } | ConvertTo-Json
        
        $headers = @{
            Authorization = "Bearer $token"
            Accept = "application/vnd.github.v3+json"
        }
        
        $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body -ContentType "application/json"
        Write-Host "Repository created: $($response.html_url)" -ForegroundColor Green
    } catch {
        if ($_.Exception.Response.StatusCode -eq 422) {
            Write-Host "Repository might already exist, continuing..." -ForegroundColor Yellow
        } else {
            Write-Host "Error creating repo: $_" -ForegroundColor Red
        }
    }
} else {
    Write-Host "`nCould not get GitHub token. Please:" -ForegroundColor Red
    Write-Host "1. Run: gh auth login" -ForegroundColor Yellow
    Write-Host "2. Or create repo manually at: https://github.com/new" -ForegroundColor Yellow
    Write-Host "3. Then run this script again" -ForegroundColor Yellow
    exit 1
}

# Initialize git if needed
if (-not (Test-Path ".git")) {
    Write-Host "`nInitializing git repository..." -ForegroundColor Green
    git init
}

# Add and commit
Write-Host "`nAdding files..." -ForegroundColor Green
git add .
Write-Host "Committing..." -ForegroundColor Green
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy" --allow-empty

# Set branch
Write-Host "Setting branch to main..." -ForegroundColor Green
git branch -M main

# Set remote
Write-Host "Setting remote..." -ForegroundColor Green
git remote remove origin 2>$null
git remote add origin https://github.com/waplebe/almay2.git

# Push
Write-Host "`nPushing to GitHub..." -ForegroundColor Green
git push -u origin main

Write-Host "`n=== Done! ===" -ForegroundColor Cyan
Write-Host "Repository: https://github.com/waplebe/almay2" -ForegroundColor Green
