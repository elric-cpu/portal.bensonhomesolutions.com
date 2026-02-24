#!/bin/bash
# SSH Key Generation Script for Hostinger Deployment
# Run this on your LOCAL machine, NOT in the sandbox

echo "=========================================="
echo "  SSH Key Generator for Hostinger"
echo "=========================================="
echo ""

# Check if key already exists
if [ -f "$HOME/.ssh/hostinger_deploy" ]; then
    echo "⚠️  Key already exists at ~/.ssh/hostinger_deploy"
    read -p "Overwrite? (y/N): " confirm
    if [[ $confirm != [yY] ]]; then
        echo "Aborted."
        exit 0
    fi
fi

# Generate key
echo "🔐 Generating SSH key pair..."
ssh-keygen -t ed25519 -C "github-actions-deploy" -f "$HOME/.ssh/hostinger_deploy" -N ""

if [ $? -ne 0 ]; then
    echo "⚠️  ed25519 not supported, trying RSA..."
    ssh-keygen -t rsa -b 4096 -C "github-actions-deploy" -f "$HOME/.ssh/hostinger_deploy" -N ""
fi

echo ""
echo "✅ SSH key pair generated!"
echo ""
echo "=========================================="
echo "  NEXT STEPS:"
echo "=========================================="
echo ""
echo "1. ADD PUBLIC KEY TO HOSTINGER:"
echo "   Copy this ENTIRE block:"
echo ""
cat "$HOME/.ssh/hostinger_deploy.pub"
echo ""
echo "   → Go to Hostinger hPanel → Advanced → SSH Access"
echo "   → Click 'Add SSH Key'"
echo "   → Paste the key above"
echo ""
echo "2. ADD PRIVATE KEY TO GITHUB:"
echo "   Copy this ENTIRE block (keep it secret!):"
echo ""
cat "$HOME/.ssh/hostinger_deploy"
echo ""
echo "   → Go to GitHub → Your Repository → Settings → Secrets"
echo "   → Click 'New repository secret'"
echo "   → Name: HOSTINGER_SSH_KEY"
echo "   → Value: Paste the private key above"
echo ""
echo "3. CONFIGURE OTHER SECRETS:"
echo "   HOSTINGER_SSH_SERVER: (your server IP from hPanel)"
echo "   HOSTINGER_SSH_USERNAME: (your username, e.g., u123456789)"
echo "   HOSTINGER_SSH_PORT: (usually 22 or 65002)"
echo "   HOSTINGER_SSH_PATH: (/home/YOUR_USERNAME/public_html/portal/)"
echo ""
echo "4. TEST CONNECTION:"
echo "   ssh -i ~/.ssh/hostinger_deploy -p PORT USERNAME@SERVER"
echo ""
echo "=========================================="
echo "  IMPORTANT SECURITY NOTES:"
echo "=========================================="
echo "• NEVER share the private key"
echo "• NEVER commit the private key to git"
echo "• Store the private key securely"
echo "• Rotate keys every 90 days"
echo "=========================================="
