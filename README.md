# Benson Home Solutions Portal

Welcome to the Benson Home Solutions Portal - a project management hub built with the "Welcome to Gumloop" aesthetic.

## 🌐 Live Site

**URL:** https://portal.bensonhomesolutions.com

## ✨ Features

- **Dark Mode Toggle** - Smooth theme switching with system preference detection
- **Responsive Design** - Mobile-first approach with breakpoints at 768px
- **Accessibility** - WCAG 2.1 AA compliant with skip links, ARIA labels, and keyboard navigation
- **Portal Navigation** - 6 main sections: Projects, Estimates, Documents, Schedule, Messages, Payments
- **Smooth Animations** - CSS animations with reduced motion support

## 🎨 Design System

### Colors (Light Mode)
- Primary: `#2563eb` (Blue)
- Secondary: `#f59e0b` (Amber)
- Background: `#f8fafc` (Slate 50)
- Surface: `#ffffff` (White)
- Text Primary: `#1e293b` (Slate 800)
- Text Secondary: `#64748b` (Slate 500)

### Colors (Dark Mode)
- Primary: `#60a5fa` (Blue 400)
- Secondary: `#fbbf24` (Amber 400)
- Background: `#0f172a` (Slate 900)
- Surface: `#1e293b` (Slate 800)
- Text Primary: `#f8fafc` (Slate 50)
- Text Secondary: `#cbd5e1` (Slate 300)

### Typography
- Font Family: Inter (Google Fonts)
- Weights: 300, 400, 500, 600, 700
- Base Size: 16px
- Line Height: 1.6

## 🚀 Development

### Local Development

```bash
# Clone the repository
git clone <repository-url>
cd portal

# Start a local server
python3 -m http.server 8000
# or
npx serve

# Open in browser
open http://localhost:8000
```

### File Structure

```
portal/
├── .github/
│   └── workflows/
│       ├── ci.yml          # Lint and validation
│       └── deploy.yml      # Deployment to Hostinger
├── css/
│   └── styles.css          # Main stylesheet with dark mode
├── js/
│   └── app.js              # Theme manager and interactions
├── assets/                 # Images and other assets
├── index.html              # Main portal page
├── lighthouserc.js         # Lighthouse CI config
└── README.md               # This file
```

## 🔄 CI/CD Pipeline

### GitHub Actions Workflows

1. **CI Workflow** (`.github/workflows/ci.yml`)
   - Runs on every push and PR
   - Lints HTML, CSS, and JavaScript
   - Validates file structure
   - Runs accessibility checks
   - Performs security scans
   - Creates build artifact

2. **Deploy Workflow** (`.github/workflows/deploy.yml`)
   - Runs on push to main/master
   - Depends on successful CI
   - Deploys to Hostinger via FTP
   - Runs Lighthouse performance check

### Required Secrets

Add these secrets to your GitHub repository:

- `HOSTINGER_FTP_SERVER` - Your Hostinger FTP server (e.g., `ftp.bensonhomesolutions.com`)
- `HOSTINGER_FTP_USERNAME` - Your Hostinger FTP username
- `HOSTINGER_FTP_PASSWORD` - Your Hostinger FTP password

## 🌙 Dark Mode Implementation

### Features

- **System Preference Detection** - Automatically detects user's OS theme preference
- **Manual Toggle** - Fixed position toggle button in top-right corner
- **Persistent Storage** - Saves user preference to localStorage
- **Smooth Transitions** - CSS transitions on all themeable properties
- **Reduced Motion Support** - Respects `prefers-reduced-motion` setting

### Keyboard Shortcuts

- `Alt + Click` on theme toggle - Reset to system preference
- `Right Click` on theme toggle - Reset to system preference

### CSS Custom Properties

All theme colors are defined as CSS custom properties in `:root` (light) and `[data-theme="dark"]` selectors. This allows for instant theme switching without page reload.

## 📱 Responsive Breakpoints

- **Mobile**: < 768px
  - Single column grid
  - Reduced padding
  - Smaller typography
  - Hidden theme toggle text (icon only)

- **Tablet**: 768px - 1024px
  - 2-column grid
  - Standard spacing

- **Desktop**: > 1024px
  - 3-column grid (auto-fit)
  - Full spacing and animations

## ♿ Accessibility Features

- **WCAG 2.1 AA Compliant**
- Skip to main content link
- ARIA labels on interactive elements
- Keyboard navigation support
- Focus indicators on all interactive elements
- Color contrast ratios > 4.5:1
- Reduced motion support
- Screen reader tested

## 🚀 Deployment Instructions

### Initial Setup

1. **Create GitHub Repository**
   ```bash
   git init
   git add .
   git commit -m "Initial portal setup"
   git branch -M main
   git remote add origin <your-repo-url>
   git push -u origin main
   ```

2. **Add GitHub Secrets**
   - Go to Settings → Secrets and variables → Actions
   - Add `HOSTINGER_FTP_SERVER`
   - Add `HOSTINGER_FTP_USERNAME`
   - Add `HOSTINGER_FTP_PASSWORD`

3. **Configure Hostinger**
   - Ensure FTP access is enabled
   - Create `/public_html/portal/` directory
   - Set appropriate permissions (755)

### Deploy

Push to main branch triggers automatic deployment:
```bash
git add .
git commit -m "Update portal with new features"
git push origin main
```

Monitor deployment in GitHub Actions tab.

## 📊 Performance Targets

- **Lighthouse Score**: > 90 on all metrics
- **First Contentful Paint**: < 1.5s
- **Time to Interactive**: < 3.5s
- **Cumulative Layout Shift**: < 0.1

## 🔒 Security Considerations

- No sensitive data in client-side code
- HTTPS enforced
- Content Security Policy headers
- Regular dependency updates
- FTP credentials stored as GitHub secrets

## 📝 Changelog

### v1.0.0 (2026-02-23)
- Initial portal release
- Dark mode toggle with system preference detection
- Responsive design
- CI/CD pipeline with GitHub Actions
- Hostinger deployment automation
- Accessibility compliance (WCAG 2.1 AA)

## 📞 Support

For issues or questions:
- Email: elric@bensonhomesolutions.com
- GitHub Issues: [Repository Issues]

---

**Built with ❤️ by Benson Home Solutions**