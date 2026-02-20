$log = "c:\Users\bookf\push-debug.txt"
cd "c:\Users\bookf\OneDrive\Desktop\Алмай2"

"=== Fix and Push Almay2 ===" | Out-File $log -Encoding utf8
Get-Date | Out-File $log -Append -Encoding utf8

# Configure git
"Configuring git..." | Out-File $log -Append -Encoding utf8
git config user.email "bookf@example.com" 2>&1 | Out-File $log -Append -Encoding utf8
git config user.name "bookf" 2>&1 | Out-File $log -Append -Encoding utf8

# Check status
"Git status:" | Out-File $log -Append -Encoding utf8
git status 2>&1 | Out-File $log -Append -Encoding utf8

# Add files
"Adding files..." | Out-File $log -Append -Encoding utf8
git add -A 2>&1 | Out-File $log -Append -Encoding utf8

# List files
"Files in index:" | Out-File $log -Append -Encoding utf8
git ls-files 2>&1 | Out-File $log -Append -Encoding utf8

# Commit
"Committing..." | Out-File $log -Append -Encoding utf8
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy" 2>&1 | Out-File $log -Append -Encoding utf8

# Check log
"Git log:" | Out-File $log -Append -Encoding utf8
git log --oneline -3 2>&1 | Out-File $log -Append -Encoding utf8

# Branch
"Setting branch..." | Out-File $log -Append -Encoding utf8
git branch -M main 2>&1 | Out-File $log -Append -Encoding utf8

# Remote
"Remote:" | Out-File $log -Append -Encoding utf8
git remote -v 2>&1 | Out-File $log -Append -Encoding utf8

# Push
"Pushing..." | Out-File $log -Append -Encoding utf8
git push -u origin main 2>&1 | Out-File $log -Append -Encoding utf8

"Done!" | Out-File $log -Append -Encoding utf8
Write-Host "Check $log for details"
