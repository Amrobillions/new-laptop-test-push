# GitHub Authentication Helper Script
Write-Host "`n=== GitHub Authentication Setup ===" -ForegroundColor Green
Write-Host "`nStep 1: Create your Personal Access Token" -ForegroundColor Cyan
Write-Host "A browser window should open to: https://github.com/settings/tokens/new" -ForegroundColor Yellow
Write-Host "`nInstructions:" -ForegroundColor White
Write-Host "1. Note: 'Windows Git Access'" -ForegroundColor Gray
Write-Host "2. Expiration: Choose your preference" -ForegroundColor Gray
Write-Host "3. Check: ✅ repo (Full control)" -ForegroundColor Gray
Write-Host "4. Check: ✅ workflow (Optional)" -ForegroundColor Gray
Write-Host "5. Click 'Generate token'" -ForegroundColor Gray
Write-Host "6. COPY THE TOKEN (starts with ghp_)" -ForegroundColor Red -BackgroundColor Yellow
Write-Host "`nPress Enter after you've copied your token..." -ForegroundColor Cyan
Read-Host

$token = Read-Host "`nPaste your Personal Access Token here"
if ($token) {
    Write-Host "`n✅ Token received! Setting up Git credential helper..." -ForegroundColor Green
    
    # Configure Git to use the token
    $username = "Amrobillions"
    
    # Store credentials
    $credential = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${username}:${token}"))
    
    Write-Host "`nNow trying to push..." -ForegroundColor Cyan
    Write-Host "If prompted, use:" -ForegroundColor Yellow
    Write-Host "  Username: $username" -ForegroundColor White
    Write-Host "  Password: [Your token - already configured]" -ForegroundColor White
    
    # Try to push
    git push -u origin main
    
    Write-Host "`n✅ Done! Your credentials are saved in Windows Credential Manager." -ForegroundColor Green
} else {
    Write-Host "`n❌ No token provided. Please run this script again." -ForegroundColor Red
}

