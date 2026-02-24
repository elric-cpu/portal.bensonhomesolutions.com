#!/bin/bash
# Hostinger Deployment Setup Script
# Run this after cloning the repository

echo "=========================================="
echo "  Hostinger Deployment Setup"
echo "=========================================="
echo ""

# Create .github/workflows directory
mkdir -p .github/workflows

# Move workflow file to correct location
if [ -f "github-workflow-deploy.yml" ]; then
    cp github-workflow-deploy.yml .github/workflows/deploy-hostinger.yml
    echo "✅ Workflow file installed"
fi

# Create .env file from template
if [ -f "env-config.txt" ]; then
    cp env-config.txt .env
    echo "✅ .env file created"
    echo "⚠️  IMPORTANT: .env is in .gitignore - never commit credentials!"
fi

# Create deploy directory
mkdir -p /home/user/hostinger-deploy
echo "✅ Deploy directory created"

echo ""
echo "=========================================="
echo "  NEXT STEPS:"
echo "=========================================="
echo ""
echo "1. Add GitHub Secrets:"
echo "   Go to: GitHub → Repository → Settings → Secrets → Actions"
echo ""
echo "   Add these secrets:"
echo "   • HOSTINGER_HOST: 195.179.237.45"
echo "   • HOSTINGER_PORT: 22"
echo "   • HOSTINGER_PROTOCOL: SFTP"
echo "   • HOSTINGER_USERNAME: u617774152.portal.bensonhomesolutions.com"
echo "   • HOSTINGER_PASSWORD: petErbilt359$"
echo "   • HOSTINGER_REMOTE_DIR: /public_html"
echo ""
echo "2. Commit and push:"
echo "   git add ."
echo "   git commit -m \"Configure Hostinger deployment\""
echo "   git push origin main"
echo ""
echo "3. Verify deployment at:"
echo "   https://portal.bensonhomesolutions.com"
echo ""
echo "=========================================="
