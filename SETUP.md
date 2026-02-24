# Setup Guide - CI/CD with GitHub Actions and Hostinger

## Quick Start

### 1. Initialize Git Repository

```bash
cd /home/user/portal

git init
git add .
git commit -m "Initial portal release with dark mode and CI/CD"
```

### 2. Create GitHub Repository

1. Go to https://github.com/new
2. Name: `benson-home-solutions-portal`
3. Make it private (recommended for business)
4. Do NOT initialize with README (we already have one)
5. Click "Create repository"

### 3. Connect Local to GitHub

```bash
# Add remote (replace with your actual repo URL)
git remote add origin https://github.com/YOUR_USERNAME/benson-home-solutions-portal.git

# Push to main
git branch -M main
git push -u origin main
```

### 4. Configure GitHub Secrets

Go to Settings → Secrets and variables → Actions → New repository secret

Add these 3 secrets:

| Secret Name | Value | How to Get It |
|-------------|-------|---------------|
| `HOSTINGER_FTP_SERVER` | Your FTP server address | Hostinger hPanel → Files → FTP Accounts |
| `HOSTINGER_FTP_USERNAME` | Your FTP username | Same as above |
| `HOSTINGER_FTP_PASSWORD` | Your FTP password | Same as above |

### 5. Configure Hostinger

1. Log into Hostinger hPanel
2. Go to **Files** → **File Manager**
3. Navigate to `public_html/`
4. Create folder `portal` if it doesn't exist
5. Ensure the folder has read/write permissions (755)

### 6. First Deployment

```bash
# Make a small change to trigger deployment
echo "// Deployed $(date)" >> js/app.js
git add .
git commit -m "Trigger initial deployment"
git push origin main
```

### 7. Monitor Deployment

1. Go to your GitHub repository
2. Click **Actions** tab
3. Watch the workflow run
4. Green checkmark = successful deployment

### 8. Verify Live Site

Visit: https://portal.bensonhomesolutions.com

---

## How It Works

### Automatic Deployment Flow:

```
Push to main
    ↓
GitHub Actions triggers
    ↓
Build job validates files
    ↓
Deploy job uploads to Hostinger
    ↓
Site is live!
```

### File Structure on Hostinger:

```
public_html/
└── portal/
    ├── index.html
    ├── css/
    │   └── styles.css
    └── js/
        └── app.js
```

---

## Workflow Files

### `.github/workflows/ci.yml`
- Runs on every push and pull request
- Validates HTML structure
- Checks required files exist
- Runs accessibility checks
- Performs security scans

### `.github/workflows/deploy.yml`
- Runs only on pushes to main/master
- Depends on CI passing
- Creates build artifact
- Deploys via FTP to Hostinger
- Runs Lighthouse performance check

---

## Troubleshooting

### Deployment Fails

1. **Check Secrets**: Verify all 3 secrets are set correctly
2. **FTP Credentials**: Test login with an FTP client (FileZilla)
3. **Folder Permissions**: Ensure `/public_html/portal/` is writable
4. **Server Path**: Confirm server directory path in workflow

### Files Not Updating

1. Clear browser cache (Ctrl+Shift+R)
2. Check Hostinger File Manager for file timestamps
3. Review GitHub Actions logs for errors

### CI Fails

1. Check the Actions tab for error details
2. Common issues:
   - Missing required files
   - Malformed HTML structure
   - Security warnings about inline scripts

---

## Manual Deployment (Backup Method)

If CI/CD fails, deploy manually:

```bash
# Zip the portal folder
cd /home/user/portal
zip -r portal.zip index.html css js

# Upload via Hostinger File Manager:
# 1. Go to hPanel → Files → File Manager
# 2. Navigate to public_html/portal/
# 3. Click Upload → Select portal.zip
# 4. Extract the zip file
```

---

## Development Workflow

### Making Changes:

```bash
# Edit files locally
nano index.html

# Stage changes
git add index.html

# Commit with descriptive message
git commit -m "Update hero section with new copy"

# Push to deploy
git push origin main
```

### Branch Strategy:

- `main` - Production branch (auto-deploys)
- `develop` - Development branch
- Feature branches: `feature/dark-mode`, `feature/new-section`

---

## Useful Commands

```bash
# Check git status
git status

# View commit history
git log --oneline

# Pull latest changes
git pull origin main

# Force re-deploy (empty commit)
git commit --allow-empty -m "Trigger re-deployment"
git push

# View remote URL
git remote -v
```

---

## Next Steps

1. ☐ Set up GitHub repository
2. ☐ Configure GitHub Secrets
3. ☐ Test initial deployment
4. ☐ Set up custom domain DNS (if needed)
5. ☐ Configure SSL certificate in Hostinger
6. ☐ Set up monitoring/alerts

---

## Support

- GitHub Actions docs: https://docs.github.com/en/actions
- Hostinger FTP guide: https://support.hostinger.com/en/articles/1583507-how-to-use-ftp
- Issues? Contact: elric@bensonhomesolutions.com