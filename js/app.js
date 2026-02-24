// Benson Home Solutions Portal - Theme Manager
(function() {
    'use strict';
    
    const ThemeManager = {
        STORAGE_KEY: 'benson-portal-theme',
        
        init() {
            this.loadTheme();
            this.createToggle();
        },
        
        getPreferredTheme() {
            const saved = localStorage.getItem(this.STORAGE_KEY);
            if (saved) return saved;
            if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) return 'dark';
            return 'light';
        },
        
        loadTheme() {
            this.applyTheme(this.getPreferredTheme());
        },
        
        applyTheme(theme) {
            document.documentElement.setAttribute('data-theme', theme);
            this.updateToggleButton(theme);
        },
        
        toggleTheme() {
            const current = document.documentElement.getAttribute('data-theme');
            const next = current === 'dark' ? 'light' : 'dark';
            this.applyTheme(next);
            localStorage.setItem(this.STORAGE_KEY, next);
            showNotification(next === 'dark' ? '🌙 Dark mode enabled' : '☀️ Light mode enabled');
        },
        
        createToggle() {
            const toggle = document.createElement('div');
            toggle.className = 'theme-toggle';
            toggle.innerHTML = '<button class="theme-toggle-btn" id="theme-toggle"><span class="theme-icon">🌙</span><span class="theme-text">Theme</span></button>';
            document.body.appendChild(toggle);
            document.getElementById('theme-toggle').addEventListener('click', () => this.toggleTheme());
        },
        
        updateToggleButton(theme) {
            const icon = document.querySelector('.theme-icon');
            const text = document.querySelector('.theme-text');
            if (icon && text) {
                icon.textContent = theme === 'dark' ? '☀️' : '🌙';
                text.textContent = theme === 'dark' ? 'Light' : 'Dark';
            }
        }
    };
    
    function showNotification(message) {
        const existing = document.querySelector('.portal-notification');
        if (existing) existing.remove();
        
        const notification = document.createElement('div');
        notification.className = 'portal-notification';
        notification.innerHTML = `<span>🔔</span><span>${message}</span>`;
        document.body.appendChild(notification);
        
        setTimeout(() => {
            notification.style.animation = 'slideOut 0.3s ease-out forwards';
            setTimeout(() => notification.remove(), 300);
        }, 3000);
    }
    
    document.addEventListener('DOMContentLoaded', () => {
        ThemeManager.init();
        
        document.querySelectorAll('.portal-card').forEach(card => {
            card.addEventListener('click', function(e) {
                e.preventDefault();
                const section = this.getAttribute('href').replace('#', '');
                showNotification(section.charAt(0).toUpperCase() + section.slice(1) + ' section coming soon!');
            });
        });
        
        document.querySelector('.login-btn')?.addEventListener('click', () => {
            showNotification('Login system coming soon!');
        });
    });
})();