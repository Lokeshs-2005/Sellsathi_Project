# Sellsathi GitHub Push Script
# This script will prepare and push the project to GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Sellsathi GitHub Push Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check if we're in the right directory
$currentPath = Get-Location
Write-Host "Current directory: $currentPath" -ForegroundColor Yellow

if (-not (Test-Path "package.json")) {
    Write-Host "ERROR: Not in Sellsathi directory!" -ForegroundColor Red
    Write-Host "Please run this script from: C:\Users\Lokesh S\Desktop\backup final lets do\Sellsathi" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Correct directory confirmed" -ForegroundColor Green
Write-Host ""

# Step 2: Check git status
Write-Host "Checking git status..." -ForegroundColor Yellow
git status --short

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "IMPORTANT: Before proceeding, make sure you have:" -ForegroundColor Yellow
Write-Host "1. Created a new repository on GitHub" -ForegroundColor White
Write-Host "2. Repository name (e.g., sellsathi-ecommerce)" -ForegroundColor White
Write-Host "3. Your GitHub username: Lokeshs-2005" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Ask for confirmation
$confirm = Read-Host "Have you created the GitHub repository? (yes/no)"
if ($confirm -ne "yes") {
    Write-Host ""
    Write-Host "Please create a repository on GitHub first:" -ForegroundColor Yellow
    Write-Host "1. Go to https://github.com/Lokeshs-2005" -ForegroundColor White
    Write-Host "2. Click '+' → 'New repository'" -ForegroundColor White
    Write-Host "3. Name it (e.g., sellsathi-ecommerce)" -ForegroundColor White
    Write-Host "4. DO NOT initialize with README" -ForegroundColor Red
    Write-Host "5. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    Write-Host "Then run this script again!" -ForegroundColor Green
    exit 0
}

# Get repository name
Write-Host ""
$repoName = Read-Host "Enter your repository name (e.g., sellsathi-ecommerce)"

if ([string]::IsNullOrWhiteSpace($repoName)) {
    Write-Host "ERROR: Repository name cannot be empty!" -ForegroundColor Red
    exit 1
}

# Construct repository URL
$repoUrl = "https://github.com/Lokeshs-2005/$repoName.git"
Write-Host ""
Write-Host "Repository URL: $repoUrl" -ForegroundColor Cyan
Write-Host ""

# Step 3: Add all files
Write-Host "Adding all files to git..." -ForegroundColor Yellow
git add .

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to add files!" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Files added successfully" -ForegroundColor Green
Write-Host ""

# Step 4: Commit
Write-Host "Creating commit..." -ForegroundColor Yellow
$commitMessage = @"
Initial commit: Complete Sellsathi E-Commerce Platform

- Frontend: React 18 with Vite, Tailwind CSS
- Backend: Node.js with Express, Firebase
- Features: Payment (Razorpay), Shipping (Shiprocket), Multi-role dashboards
- Team: 8 members (4 Frontend + 4 Backend)
- Status: Production Ready
- Documentation: Complete with deployment guide
"@

git commit -m $commitMessage

if ($LASTEXITCODE -ne 0) {
    Write-Host "WARNING: Commit may have failed or nothing to commit" -ForegroundColor Yellow
}

Write-Host "✓ Commit created" -ForegroundColor Green
Write-Host ""

# Step 5: Check if remote exists
Write-Host "Checking remote repository..." -ForegroundColor Yellow
$remoteExists = git remote get-url origin 2>$null

if ($remoteExists) {
    Write-Host "Remote 'origin' already exists: $remoteExists" -ForegroundColor Yellow
    $updateRemote = Read-Host "Do you want to update it? (yes/no)"
    
    if ($updateRemote -eq "yes") {
        git remote remove origin
        git remote add origin $repoUrl
        Write-Host "✓ Remote updated" -ForegroundColor Green
    }
} else {
    git remote add origin $repoUrl
    Write-Host "✓ Remote added" -ForegroundColor Green
}

Write-Host ""

# Step 6: Push to GitHub
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "You may be asked for authentication" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  SUCCESS! Project pushed to GitHub" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your repository is now available at:" -ForegroundColor Cyan
    Write-Host "https://github.com/Lokeshs-2005/$repoName" -ForegroundColor White
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Visit your repository on GitHub" -ForegroundColor White
    Write-Host "2. Add description and topics" -ForegroundColor White
    Write-Host "3. Share the link with management" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  Push failed!" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Common solutions:" -ForegroundColor Yellow
    Write-Host "1. Authentication issue:" -ForegroundColor White
    Write-Host "   - Use GitHub CLI: gh auth login" -ForegroundColor Gray
    Write-Host "   - Or use Personal Access Token" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Repository doesn't exist:" -ForegroundColor White
    Write-Host "   - Create it on GitHub first" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. Branch mismatch:" -ForegroundColor White
    Write-Host "   - Try: git push -u origin main --force" -ForegroundColor Gray
    Write-Host ""
    Write-Host "See GITHUB_PUSH_INSTRUCTIONS.md for detailed help" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
