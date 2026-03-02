// ===== AceBank Theme Toggle & UI Utils =====
(function () {
    var STORAGE_KEY = 'acebank-theme';

    // Apply saved theme immediately (before DOM loads to prevent flash)
    // Default to 'dark' if nothing is saved
    var saved = localStorage.getItem(STORAGE_KEY) || 'dark';
    document.documentElement.setAttribute('data-theme', saved);

    document.addEventListener('DOMContentLoaded', function () {
        // --- 1. Theme Switcher Logic ---
        var btn = document.getElementById('theme-toggle');
        if (btn) {
            function getTheme() {
                return document.documentElement.getAttribute('data-theme') || 'dark';
            }

            function updateIcon() {
                var theme = getTheme();
                btn.innerHTML = theme === 'dark' ? '☀️' : '🌙';
                btn.setAttribute('aria-label', theme === 'dark' ? 'Switch to Light Mode' : 'Switch to Dark Mode');
            }

            btn.addEventListener('click', function () {
                var next = getTheme() === 'dark' ? 'light' : 'dark';
                document.documentElement.setAttribute('data-theme', next);
                localStorage.setItem(STORAGE_KEY, next);
                updateIcon();
            });

            updateIcon();
        }

        // --- 2. Password Visibility Toggle ---
        // Auto-initializes on all password inputs
        var passwordInputs = document.querySelectorAll('input[type="password"]');
        passwordInputs.forEach(function (input) {
            // Skip if already wrapped or marked
            if (input.parentElement.classList.contains('pw-wrapper')) return;

            // Create wrapper
            var wrapper = document.createElement('div');
            wrapper.className = 'pw-wrapper';

            // Create toggle button
            var toggleBtn = document.createElement('button');
            toggleBtn.type = 'button';
            toggleBtn.className = 'pw-toggle';
            toggleBtn.setAttribute('aria-label', 'Toggle password visibility');
            toggleBtn.innerHTML = '👁️';
            toggleBtn.tabIndex = -1;

            // Wrap the input
            input.parentNode.insertBefore(wrapper, input);
            wrapper.appendChild(input);
            wrapper.appendChild(toggleBtn);

            // Toggle logic
            toggleBtn.addEventListener('click', function () {
                if (input.type === 'password') {
                    input.type = 'text';
                    toggleBtn.innerHTML = '🙈';
                } else {
                    input.type = 'password';
                    toggleBtn.innerHTML = '👁️';
                }
                input.focus();
            });
        });

        // --- 3. Animation Refresh (Ensures stagger works if page loads slow) ---
        // This force-triggers animations by ensuring opacity is handled if stagger class is present
        var staggers = document.querySelectorAll('[class*="stagger-"]');
        staggers.forEach(function (el) {
            el.style.opacity = '0'; // Initial state for JS-aware browsers
            setTimeout(function () {
                el.style.opacity = ''; // Let CSS take over
            }, 10);
        });

    });
})();
