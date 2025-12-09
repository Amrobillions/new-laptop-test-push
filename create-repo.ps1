# Create GitHub repository using API
$repoName = "new-laptop-test-push"
$username = "amrobillions"
$token = Read-Host "Enter your GitHub Personal Access Token (or press Enter to create repo manually)"

if ($token) {
    $headers = @{
        "Authorization" = "token $token"
        "Accept" = "application/vnd.github.v3+json"
    }
    
    $body = @{
        name = $repoName
        description = "Test repository for new laptop push"
        private = $false
    } | ConvertTo-Json
    
    try {
        $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body
        Write-Host "✅ Repository created: $($response.html_url)" -ForegroundColor Green
        return $true
    } catch {
        Write-Host "❌ Error creating repository: $_" -ForegroundColor Red
        return $false
    }
} else {
    Write-Host "Please create the repository manually at: https://github.com/new" -ForegroundColor Yellow
    Write-Host "Repository name: $repoName" -ForegroundColor Yellow
    return $false
}

