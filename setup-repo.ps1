# Setup Script - Connect local project to GitHub repository
param(
    [Parameter(Mandatory=$true)]
    [string]$RepoName
)

# Get the current directory
$projectPath = Get-Location

# Initialize Git if not already
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    git branch -M main
}

# Add remote
$remoteUrl = "https://github.com/amrobillions/$RepoName.git"
Write-Host "Setting up remote: $remoteUrl" -ForegroundColor Cyan
git remote remove origin 2>$null
git remote add origin $remoteUrl

# Stage all files
Write-Host "Staging all files..." -ForegroundColor Cyan
git add .

# Initial commit
Write-Host "Making initial commit..." -ForegroundColor Cyan
git commit -m "Initial commit"

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main

Write-Host "✅ Repository setup complete!" -ForegroundColor Green
Write-Host "Now you can just use: .\push.ps1" -ForegroundColor Yellow

