# Deployment Configuration Guide

This guide explains how to configure automated deployment from GitHub to Hostinger.

## 📋 Overview

The portal supports two deployment methods:
1. **FTP** - Easier to set up, less secure
2. **SSH/SFTP** - More secure, recommended for production

## 🔐 Required GitHub Secrets

Add these secrets to your GitHub repository: **Settings → Secrets and variables → Actions**

### For FTP Deployment (Method 1)

| Secret Name | Description | Example |
|-------------|-------------|---------|
| `HOSTINGER_FTP_SERVER` | Your Hostinger FTP server | `ftp.bensonhomesolutions.com` |
| `HOSTINGER_FTP_USERNAME` | Your FTP username | `u123456789` |
| `HOSTINGER_FTP_PASSWORD` | Your FTP password | (your password) |
| `HOSTINGER_FTP_PATH` | Server path (optional) | `/public_html/portal/` |

### For SSH/SFTP Deployment (Method 2 - Recommended)

| Secret Name | Description | Example |
|-------------|-------------|---------|
| `HOSTINGER_SSH_SERVER` | Your Hostinger server IP/hostname | `192.168.1.100` or `ssh.bensonhomesolutions.com` |
| `HOSTINGER_SSH_USERNAME` | Your SSH username | `u123456789` |
| `HOSTINGER_SSH_KEY` | Your SSH private key | (full private key content) |
| `HOSTINGER_SSH_PORT` | SSH port (optional) | `22` or `65002` |
| `HOSTINGER_SSH_PATH` | Server path (optional) | `/home/u123456789/public_html/portal/` |

---

## 🔧 Method 1: FTP Configuration

### Step 1: Get FTP Credentials from Hostinger

1. Log into [Hostinger hPanel](https://hpanel.hostinger.com)
2. Navigate to **Files → FTP Accounts**
3. Note down:
   - **FTP Server** (usually your domain or `ftp.yourdomain.com`)
   - **FTP Username** (starts with `u` followed by numbers)
   - **FTP Password** (create one if needed)

### Step 2: Create Server Directory

1. In hPanel, go to **Files → File Manager**
2. Navigate to `public_html/`
3. Create folder named `portal`
4. Set permissions to `755` (rwxr-xr-x)

### Step 3: Add GitHub Secrets

```bash
# In GitHub repository: Settings → Secrets → New repository secret

Name: HOSTINGER_FTP_SERVER
Value: ftp.bensonhomesolutions.com

Name: HOSTINGER_FTP_USERNAME
Value: u123456789

Name: HOSTINGER_FTP_PASSWORD
Value: your-ftp-password

Name: HOSTINGER_FTP_PATH (optional)
Value: /public_html/portal/
```

---

## 🔐 Method 2: SSH/SFTP Configuration (Recommended)

### Step 1: Generate SSH Key Pair

On your local machine:

```bash
# Generate a new SSH key (do NOT use your personal key)
ssh-keygen -t ed25519 -C "github-actions-deploy" -f ~/.ssh/hostinger_deploy

# For older systems that don't support ed25519:
# ssh-keygen -t rsa -b 4096 -C "github-actions-deploy" -f ~/.ssh/hostinger_deploy

# This creates:
# ~/.ssh/hostinger_deploy (private key) - KEEP SECRET
# ~/.ssh/hostinger_deploy.pub (public key) - Goes to Hostinger
```

### Step 2: Add Public Key to Hostinger

1. Display the public key:
   ```bash
   cat ~/.ssh/hostinger_deploy.pub
   ```

2. In Hostinger hPanel:
   - Go to **Advanced → SSH Access**
   - Enable SSH if not already enabled
   - Click **Add SSH Key**
   - Paste the entire contents of `hostinger_deploy.pub`
   - Save

3. Note the SSH connection details:
   - **Server/IP**: (shown in SSH Access page)
   - **Username**: (usually same as FTP username)
   - **Port**: (usually 22 or a custom port like 65002)

### Step 3: Add Private Key to GitHub Secrets

1. Display the private key (keep this SECRET):
   ```bash
   cat ~/.ssh/hostinger_deploy
   ```

2. In GitHub, add these secrets:

```bash
Name: HOSTINGER_SSH_SERVER
Value: 192.168.1.100 (or your server's hostname)

Name: HOSTINGER_SSH_USERNAME
Value: u123456789

Name: HOSTINGER_SSH_KEY
Value: (paste entire private key including BEGIN/END lines)

Name: HOSTINGER_SSH_PORT
Value: 22 (or your custom port)

Name: HOSTINGER_SSH_PATH
Value: /home/u123456789/public_html/portal/
```

### Step 4: Create Remote Directory

```bash
# SSH into your Hostinger account
ssh -p 22 -i ~/.ssh/hostinger_deploy u123456789@192.168.1.100

# Create the portal directory
mkdir -p /home/u123456789/public_html/portal
exit
```

---

## 🚀 Testing Deployment

### Trigger Manual Deployment

1. Go to **Actions** tab in GitHub
2. Select **Deploy to Hostinger** workflow
3. Click **Run workflow**
4. Choose deployment method (or use "auto")
5. Click **Run workflow**

### Automatic Deployment

Push to `main` branch to trigger automatic deployment:

```bash
git add .
git commit -m "Update portal content"
git push origin main
```

---

## 🔍 Troubleshooting

### FTP Connection Failed

```
Error: Connection refused / Connection timeout
```
**Solutions:**
- Verify FTP server address in hPanel
- Check if FTP is enabled (hPanel → FTP Accounts)
- Verify firewall settings
- Try passive mode: Add `protocol: ftps` to workflow (for FTPS)

### SSH Key Authentication Failed

```
Error: Permission denied (publickey)
```
**Solutions:**
- Ensure public key was added to Hostinger SSH Access
- Check private key format (must include BEGIN/END lines)
- Verify SSH is enabled in hPanel
- Try different port (check hPanel for correct port)

### File Not Found After Deployment

```
Error: 404 Not Found
```
**Solutions:**
- Verify `HOSTINGER_*_PATH` secret points to correct directory
- Check that `index.html` is in the root of deployment
- Ensure directory permissions are 755

### Deployment Succeeds But Site Not Updated

**Solutions:**
- Clear browser cache (Ctrl+Shift+R)
- Check Hostinger File Manager for file timestamps
- Verify CDN cache is cleared (if using Cloudflare)

---

## 🔒 Security Best Practices

### SSH Key Security
- **Never** commit SSH keys to the repository
- Use a dedicated deployment key (not your personal key)
- Rotate keys every 90 days
- Remove old keys from Hostinger when rotating

### FTP Security
- Use FTPS (FTP over TLS) when possible
- Use strong passwords (20+ characters)
- Rotate passwords every 90 days
- Consider switching to SSH/SFTP for better security

### Repository Security
- Keep the repository private
- Use branch protection on `main`
- Require reviews for deployment changes
- Enable 2FA on GitHub account

---

## 📊 Deployment Monitoring

### View Deployment Logs

1. Go to **Actions** tab in GitHub
2. Click on the latest workflow run
3. View logs for each step

### Deployment Notifications

The workflow automatically outputs deployment information:
- ✅ Success or ❌ Failure status
- 🌐 Site URL
- 📦 Version number
- ⏰ Timestamp

### Version Tracking

Each deployment creates a `version.json` file:
```json
{
  "version": "1.0.42",
  "deployed": "2026-02-23T20:30:00Z",
  "method": "ssh",
  "commit": "abc123..."
}
```

Access at: `https://portal.bensonhomesolutions.com/version.json`

---

## 🔄 Switching Between FTP and SSH

### Switch to SSH (from FTP)

1. Set up SSH keys (see Method 2 above)
2. Add SSH secrets to GitHub
3. Remove or keep FTP secrets (SSH takes priority)
4. Trigger new deployment

### Switch to FTP (from SSH)

1. Delete the `HOSTINGER_SSH_KEY` secret from GitHub
2. Ensure FTP secrets are set
3. Trigger new deployment
4. System will automatically fall back to FTP

---

## 📞 Support

If you encounter issues:

1. Check the [Hostinger Knowledge Base](https://support.hostinger.com/)
2. Review [GitHub Actions Documentation](https://docs.github.com/en/actions)
3. Contact Hostinger Support for server-specific issues
4. Check workflow logs in GitHub Actions for detailed error messages

---

## ✅ Quick Checklist

Before your first deployment:

- [ ] FTP or SSH credentials obtained from Hostinger
- [ ] `portal` directory created in `public_html/`
- [ ] Directory permissions set to 755
- [ ] GitHub Secrets configured (see table above)
- [ ] SSH public key added to Hostinger (if using SSH)
- [ ] Test deployment triggered manually
- [ ] Site loads correctly at `https://portal.bensonhomesolutions.com`

---

**Last Updated:** 2026-02-23  
**Version:** 1.0  
**Contact:** elric@bensonhomesolutions.com
