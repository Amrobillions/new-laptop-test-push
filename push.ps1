# Auto Push Script - Handles everything automatically
param(
    [string]$Message = "Auto commit - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
)

# Get the current directory
$projectPath = Get-Location

# Check if it's a git repository
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    git branch -M main
}

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null
if (-not $remoteExists) {
    Write-Host "No remote repository found. Please set up the remote first." -ForegroundColor Red
    Write-Host "Run: git remote add origin https://github.com/amrobillions/your-repo-name.git" -ForegroundColor Yellow
    exit 1
}

# Stage all changes
Write-Host "Staging all changes..." -ForegroundColor Cyan
git add .

# Check if there are changes to commit
$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "No changes to commit." -ForegroundColor Green
    exit 0
}

# Commit changes
Write-Host "Committing changes: $Message" -ForegroundColor Cyan
git commit -m $Message

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
git push

Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green

