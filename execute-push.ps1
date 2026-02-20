$output = "c:\Users\bookf\push-result.txt"
"=== Push Almay2 ===" | Out-File $output -Encoding utf8
Get-Date | Out-File $output -Append -Encoding utf8

cd "c:\Users\bookf\OneDrive\Desktop\Алмай2"

# Check gh
"Checking gh..." | Out-File $output -Append -Encoding utf8
$ghCheck = gh --version 2>&1 | Out-String
$ghCheck | Out-File $output -Append -Encoding utf8

# Get token
"Getting token..." | Out-File $output -Append -Encoding utf8
$token = gh auth token 2>&1 | Out-String
$token | Out-File $output -Append -Encoding utf8

# Create repo via API
if ($token -and $token.Length -gt 10) {
    "Creating repo via API..." | Out-File $output -Append -Encoding utf8
    $headers = @{
        Authorization = "Bearer $($token.Trim())"
        Accept = "application/vnd.github.v3+json"
    }
    $body = @{
        name = "almay2"
        description = "SIMBIOZ Almay2"
        private = $false
    } | ConvertTo-Json
    
    try {
        $result = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body -ContentType "application/json"
        "Repo created: $($result.html_url)" | Out-File $output -Append -Encoding utf8
    } catch {
        "Error: $_" | Out-File $output -Append -Encoding utf8
        $_.Exception.Response | Out-File $output -Append -Encoding utf8
    }
}

# Git operations
"Git init..." | Out-File $output -Append -Encoding utf8
git init 2>&1 | Out-File $output -Append -Encoding utf8

"Git add..." | Out-File $output -Append -Encoding utf8
git add . 2>&1 | Out-File $output -Append -Encoding utf8

"Git commit..." | Out-File $output -Append -Encoding utf8
git commit -m "Almay2 v2: SIMBIOZ" --allow-empty 2>&1 | Out-File $output -Append -Encoding utf8

"Git branch..." | Out-File $output -Append -Encoding utf8
git branch -M main 2>&1 | Out-File $output -Append -Encoding utf8

"Git remote..." | Out-File $output -Append -Encoding utf8
git remote remove origin 2>$null
git remote add origin https://github.com/waplebe/almay2.git 2>&1 | Out-File $output -Append -Encoding utf8

"Git push..." | Out-File $output -Append -Encoding utf8
git push -u origin main 2>&1 | Out-File $output -Append -Encoding utf8

"Done!" | Out-File $output -Append -Encoding utf8
