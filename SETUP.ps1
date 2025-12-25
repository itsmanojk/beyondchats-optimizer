#!/usr/bin/env powershell
# BeyondChats Optimizer - Quick Setup Script
# This script helps you set up the project locally

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     BeyondChats Content Optimizer - Setup Script           ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Check prerequisites
Write-Host "📋 Checking Prerequisites..." -ForegroundColor Yellow
Write-Host ""

$checks = @(
    @{ Name = "Node.js"; Command = "node --version" },
    @{ Name = "npm"; Command = "npm --version" },
    @{ Name = "PHP"; Command = "php --version" },
    @{ Name = "Composer"; Command = "composer --version" },
    @{ Name = "MySQL"; Command = "mysql --version" },
    @{ Name = "Git"; Command = "git --version" }
)

foreach ($check in $checks) {
    try {
        $version = & ([ScriptBlock]::Create($check.Command)) 2>&1 | Select-Object -First 1
        Write-Host "✓ $($check.Name): $version" -ForegroundColor Green
    }
    catch {
        Write-Host "✗ $($check.Name): NOT INSTALLED" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "📂 Project Structure:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  beyondchats-optimizer/" -ForegroundColor Cyan
Write-Host "  ├── backend/        - Laravel REST API" -ForegroundColor Gray
Write-Host "  ├── optimizer/      - NodeJS LLM Service" -ForegroundColor Gray
Write-Host "  ├── frontend/       - React Dashboard" -ForegroundColor Gray
Write-Host "  └── docs/           - Documentation" -ForegroundColor Gray
Write-Host ""

Write-Host "📚 Documentation Files:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  1. README.md                      - Project overview" -ForegroundColor Cyan
Write-Host "  2. QUICK_START.md                 - 5-step deployment guide" -ForegroundColor Cyan
Write-Host "  3. PROJECT_SUMMARY.md             - Complete implementation guide" -ForegroundColor Cyan
Write-Host "  4. GITHUB_VERCEL_DEPLOYMENT.md    - GitHub & Vercel instructions" -ForegroundColor Cyan
Write-Host "  5. docs/SETUP_GUIDE.md            - Local development setup" -ForegroundColor Cyan
Write-Host "  6. docs/ARCHITECTURE.md           - System design & data flow" -ForegroundColor Cyan
Write-Host "  7. docs/API_DOCS.md               - REST API reference" -ForegroundColor Cyan
Write-Host "  8. docs/DEPLOYMENT.md             - Production deployment" -ForegroundColor Cyan
Write-Host ""

Write-Host "🚀 Next Steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  Step 1: Create GitHub Repository" -ForegroundColor Green
Write-Host "          Go to: https://github.com/new" -ForegroundColor Gray
Write-Host "          Repository name: beyondchats-optimizer" -ForegroundColor Gray
Write-Host ""
Write-Host "  Step 2: Push Code to GitHub" -ForegroundColor Green
Write-Host "          git remote add origin https://github.com/itsmanojk/beyondchats-optimizer.git" -ForegroundColor Gray
Write-Host "          git branch -M main" -ForegroundColor Gray
Write-Host "          git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "  Step 3: Setup Local Environment" -ForegroundColor Green
Write-Host "          Read: docs/SETUP_GUIDE.md" -ForegroundColor Gray
Write-Host ""
Write-Host "  Step 4: Deploy to Vercel & Railway" -ForegroundColor Green
Write-Host "          Read: QUICK_START.md" -ForegroundColor Gray
Write-Host ""

Write-Host "🔗 Important Links:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  GitHub Profile:  https://github.com/itsmanojk" -ForegroundColor Cyan
Write-Host "  Vercel Account:  https://vercel.com" -ForegroundColor Cyan
Write-Host "  Railway:         https://railway.app" -ForegroundColor Cyan
Write-Host "  OpenAI API:      https://platform.openai.com/account/api-keys" -ForegroundColor Cyan
Write-Host ""

Write-Host "💡 Tips:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  • Start with QUICK_START.md for fastest deployment" -ForegroundColor Gray
Write-Host "  • Use PROJECT_SUMMARY.md for complete overview" -ForegroundColor Gray
Write-Host "  • Check docs/ folder for detailed documentation" -ForegroundColor Gray
Write-Host "  • Keep .env files secure, never commit them" -ForegroundColor Gray
Write-Host "  • All API keys should be in environment variables" -ForegroundColor Gray
Write-Host ""

Write-Host "✨ You're all set! Happy coding! 🎉" -ForegroundColor Green
Write-Host ""
