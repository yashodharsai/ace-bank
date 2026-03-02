<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Forgot Password | AceBank</title>
            <meta name="description" content="Reset your AceBank account password securely with OTP.">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/password-toggle.css">
            <script src="${pageContext.request.contextPath}/js/theme.js"></script>
            <style>
                /* ===== Multi-Step Wizard ===== */
                .step {
                    display: none;
                }

                .step.active {
                    display: block;
                }

                .step-indicators {
                    display: flex;
                    justify-content: center;
                    gap: 0.75rem;
                    margin-bottom: 2rem;
                }

                .step-dot {
                    width: 10px;
                    height: 10px;
                    border-radius: 50%;
                    background: var(--bg-glass);
                    border: 2px solid var(--border-color);
                    transition: all 0.4s ease;
                }

                .step-dot.active {
                    background: var(--accent-primary);
                    border-color: var(--accent-primary);
                    box-shadow: 0 0 12px var(--accent-glow);
                    transform: scale(1.2);
                }

                .step-dot.done {
                    background: var(--accent-green);
                    border-color: var(--accent-green);
                }

                /* OTP Input Styling */
                .otp-container {
                    display: flex !important;
                    flex-direction: row !important;
                    flex-wrap: nowrap;
                    gap: 0.75rem;
                    justify-content: center;
                    align-items: center;
                    margin: 1.5rem 0;
                }

                .otp-input {
                    width: 52px !important;
                    min-width: 52px !important;
                    max-width: 52px !important;
                    height: 58px;
                    text-align: center;
                    font-size: 1.5rem !important;
                    font-weight: 700;
                    border-radius: var(--radius-md) !important;
                    letter-spacing: 0;
                    padding: 0 !important;
                    flex: 0 0 52px;
                }

                .otp-input:focus {
                    border-color: var(--accent-primary);
                    box-shadow: 0 0 0 3px var(--accent-glow);
                }

                /* Timer */
                .otp-timer {
                    text-align: center;
                    color: var(--text-muted);
                    font-size: 0.85rem;
                    margin-top: 0.5rem;
                }

                .otp-timer span {
                    color: var(--accent-amber);
                    font-weight: 600;
                }

                .resend-link {
                    color: var(--accent-secondary);
                    cursor: pointer;
                    font-weight: 600;
                }

                .resend-link:hover {
                    color: var(--accent-primary);
                }

                .resend-link.disabled {
                    color: var(--text-muted);
                    cursor: not-allowed;
                    pointer-events: none;
                }

                /* Popup Modal */
                .modal-overlay {
                    display: none;
                    position: fixed;
                    top: 0;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: rgba(0, 0, 0, 0.6);
                    backdrop-filter: blur(8px);
                    z-index: 1000;
                    align-items: center;
                    justify-content: center;
                }

                .modal-overlay.show {
                    display: flex;
                }

                .modal-box {
                    background: var(--bg-secondary);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 2rem;
                    max-width: 420px;
                    width: 90%;
                    box-shadow: var(--shadow-lg);
                    position: relative;
                    overflow: hidden;
                    animation: modalSlide 0.3s ease;
                }

                @keyframes modalSlide {
                    from {
                        transform: translateY(-20px);
                        opacity: 0;
                    }

                    to {
                        transform: translateY(0);
                        opacity: 1;
                    }
                }

                .modal-box::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, var(--accent-red), var(--accent-amber));
                }

                .modal-box h3 {
                    font-size: 1.2rem;
                    margin-bottom: 0.75rem;
                    color: var(--text-primary);
                }

                .modal-box p {
                    color: var(--text-secondary);
                    font-size: 0.9rem;
                    margin-bottom: 1.2rem;
                }

                .modal-actions {
                    display: flex;
                    gap: 0.75rem;
                }

                .modal-actions button {
                    flex: 1;
                    padding: 0.7rem;
                    border: none;
                    border-radius: var(--radius-sm);
                    font-size: 0.9rem;
                    font-weight: 600;
                    cursor: pointer;
                    font-family: 'Inter', sans-serif;
                    transition: all 0.3s ease;
                }

                .btn-modal-primary {
                    background: linear-gradient(135deg, var(--accent-primary), #4f46e5);
                    color: #fff;
                }

                .btn-modal-secondary {
                    background: var(--bg-glass);
                    color: var(--text-secondary);
                    border: 1px solid var(--border-color) !important;
                }

                /* Toast */
                .toast-fp {
                    position: fixed;
                    top: 90px;
                    right: 20px;
                    padding: 14px 24px;
                    border-radius: var(--radius-md);
                    font-size: 0.9rem;
                    font-weight: 500;
                    z-index: 1100;
                    transform: translateX(120%);
                    transition: transform 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    backdrop-filter: blur(12px);
                }

                .toast-fp.show {
                    transform: translateX(0);
                }

                .toast-fp.success {
                    background: rgba(16, 185, 129, 0.15);
                    border: 1px solid rgba(16, 185, 129, 0.4);
                    color: #34d399;
                }

                .toast-fp.error {
                    background: rgba(239, 68, 68, 0.15);
                    border: 1px solid rgba(239, 68, 68, 0.4);
                    color: #fca5a5;
                }

                .loading-spinner {
                    display: inline-block;
                    width: 18px;
                    height: 18px;
                    border: 2px solid rgba(255, 255, 255, 0.3);
                    border-top-color: #fff;
                    border-radius: 50%;
                    animation: spin 0.6s linear infinite;
                    vertical-align: middle;
                    margin-right: 8px;
                }

                @keyframes spin {
                    to {
                        transform: rotate(360deg);
                    }
                }

                .password-strength {
                    height: 4px;
                    border-radius: 2px;
                    background: var(--bg-glass);
                    margin-top: 0.3rem;
                    overflow: hidden;
                }

                .password-strength-bar {
                    height: 100%;
                    border-radius: 2px;
                    transition: all 0.3s ease;
                    width: 0%;
                }

                .strength-weak {
                    background: var(--accent-red);
                    width: 33%;
                }

                .strength-medium {
                    background: var(--accent-amber);
                    width: 66%;
                }

                .strength-strong {
                    background: var(--accent-green);
                    width: 100%;
                }
            </style>
        </head>

        <body>
            <div class="auth-wrapper fade-in-up">
                <header class="auth-header-bar">
                    <h1>Ace<span>Bank</span></h1>
                    <nav>
                        <ul
                            style="display: flex; list-style: none; gap: 1.5rem; align-items: center; margin: 0; padding: 0;">
                            <li><button id="theme-toggle" aria-label="Toggle theme"
                                    style="border: none; background: transparent; cursor: pointer; font-size: 1.2rem;">☀️</button>
                            </li>
                            <li><a href="login.jsp"
                                    style="font-weight: 500; color: var(--text-secondary); text-decoration: none;">🔐
                                    Login</a></li>
                            <li><a href="index.jsp"
                                    style="font-weight: 500; color: var(--text-secondary); text-decoration: none;">Home</a>
                            </li>
                        </ul>
                    </nav>
                </header>

                <main class="auth-card fade-in-up stagger-1" style="max-width:480px;">

                    <!-- Step Indicators -->
                    <div class="step-indicators">
                        <div class="step-dot active" id="dot1"></div>
                        <div class="step-dot" id="dot2"></div>
                        <div class="step-dot" id="dot3"></div>
                    </div>

                    <!-- ===== STEP 1: Enter Email ===== -->
                    <div class="step active" id="step1">
                        <div class="auth-header">
                            <h2>🔑 Forgot Password</h2>
                            <p>Enter your registered email address and we'll send you a verification code.</p>
                        </div>

                        <form id="emailForm" onsubmit="sendOtp(event)">
                            <div class="form-control">
                                <label for="recoveryEmail">Email Address</label>
                                <input type="email" id="recoveryEmail" name="email" placeholder="your.email@example.com"
                                    required autocomplete="email">
                            </div>

                            <button type="submit" id="sendOtpBtn">Send Verification Code</button>
                        </form>

                        <p style="margin-top:1.5rem; text-align:center;">
                            Remember your password? <a href="login.jsp">Sign in</a>
                        </p>
                    </div>

                    <!-- ===== STEP 2: Enter OTP ===== -->
                    <div class="step" id="step2">
                        <div class="auth-header">
                            <h2>📬 Verify OTP</h2>
                            <p>Enter the 6-digit code sent to <strong id="maskedEmail"></strong></p>
                        </div>

                        <form id="otpForm" onsubmit="verifyOtp(event)">
                            <div class="otp-container">
                                <input type="text" class="otp-input" maxlength="1" id="otp1" autofocus
                                    inputmode="numeric" pattern="[0-9]">
                                <input type="text" class="otp-input" maxlength="1" id="otp2" inputmode="numeric"
                                    pattern="[0-9]">
                                <input type="text" class="otp-input" maxlength="1" id="otp3" inputmode="numeric"
                                    pattern="[0-9]">
                                <input type="text" class="otp-input" maxlength="1" id="otp4" inputmode="numeric"
                                    pattern="[0-9]">
                                <input type="text" class="otp-input" maxlength="1" id="otp5" inputmode="numeric"
                                    pattern="[0-9]">
                                <input type="text" class="otp-input" maxlength="1" id="otp6" inputmode="numeric"
                                    pattern="[0-9]">
                            </div>

                            <div class="otp-timer" id="timerDisplay">
                                Code expires in <span id="countdown">05:00</span>
                            </div>

                            <button type="submit" id="verifyBtn">Verify Code</button>

                            <p style="text-align:center; margin-top:1rem; font-size:0.85rem; color:var(--text-muted);">
                                Didn't receive the code?
                                <a class="resend-link disabled" id="resendLink" onclick="resendOtp()">Resend</a>
                            </p>
                        </form>
                    </div>

                    <!-- ===== STEP 3: New Password ===== -->
                    <div class="step" id="step3">
                        <div class="auth-header">
                            <h2>🔒 Set New Password</h2>
                            <p>Choose a strong password for your account.</p>
                        </div>

                        <form id="resetForm" onsubmit="resetPassword(event)">
                            <div class="form-control">
                                <label for="newPassword">New Password</label>
                                <input type="password" id="newPassword" name="newPassword"
                                    placeholder="Minimum 6 characters" required minlength="6"
                                    oninput="checkStrength(this.value)">
                                <div class="password-strength">
                                    <div class="password-strength-bar" id="strengthBar"></div>
                                </div>
                            </div>

                            <div class="form-control">
                                <label for="confirmNewPw">Confirm Password</label>
                                <input type="password" id="confirmNewPw" name="confirmPassword"
                                    placeholder="Re-enter password" required minlength="6">
                            </div>

                            <button type="submit" id="resetBtn">Reset Password</button>
                        </form>
                    </div>

                </main>
            </div>

            <!-- ===== Wrong Email Popup ===== -->
            <div class="modal-overlay" id="wrongEmailModal">
                <div class="modal-box">
                    <h3>⚠️ Email Not Found</h3>
                    <p>The email address you entered is not linked to any account. Please check your email and try
                        again.</p>
                    <div class="form-control" style="margin-bottom:1rem;">
                        <label for="correctedEmail">Correct Email</label>
                        <input type="email" id="correctedEmail" placeholder="your.correct.email@example.com">
                    </div>
                    <div class="modal-actions">
                        <button class="btn-modal-secondary" onclick="closeModal()">Cancel</button>
                        <button class="btn-modal-primary" onclick="retryWithCorrectedEmail()">Try Again</button>
                    </div>
                </div>
            </div>

            <!-- Toast -->
            <div class="toast-fp" id="toastFp"></div>

            <script>
                var contextPath = '${pageContext.request.contextPath}';
                var timerInterval = null;
                var emailUsed = '';

                // ===== OTP Input Auto-Focus =====
                (function () {
                    var inputs = document.querySelectorAll('.otp-input');
                    inputs.forEach(function (input, idx) {
                        input.addEventListener('input', function () {
                            this.value = this.value.replace(/[^0-9]/g, '');
                            if (this.value && idx < inputs.length - 1) {
                                inputs[idx + 1].focus();
                            }
                        });
                        input.addEventListener('keydown', function (e) {
                            if (e.key === 'Backspace' && !this.value && idx > 0) {
                                inputs[idx - 1].focus();
                            }
                        });
                        input.addEventListener('paste', function (e) {
                            e.preventDefault();
                            var data = (e.clipboardData || window.clipboardData).getData('text').replace(/[^0-9]/g, '');
                            for (var i = 0; i < Math.min(data.length, 6); i++) {
                                inputs[i].value = data[i];
                            }
                            if (data.length >= 6) inputs[5].focus();
                        });
                    });
                })();

                // ===== STEP 1: Send OTP =====
                function sendOtp(e) {
                    e.preventDefault();
                    var email = document.getElementById('recoveryEmail').value.trim();
                    if (!email) return;

                    emailUsed = email;
                    var btn = document.getElementById('sendOtpBtn');
                    btn.innerHTML = '<span class="loading-spinner"></span>Sending...';
                    btn.disabled = true;

                    fetch(contextPath + '/forgot-password', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'action=sendOtp&email=' + encodeURIComponent(email)
                    })
                        .then(function (r) { return r.json(); })
                        .then(function (data) {
                            btn.innerHTML = 'Send Verification Code';
                            btn.disabled = false;

                            if (data.success) {
                                showToast('OTP sent to your email!', 'success');
                                goToStep(2);
                                document.getElementById('maskedEmail').textContent = maskEmail(email);
                                startTimer(300);
                            } else if (data.message === 'EMAIL_NOT_FOUND') {
                                document.getElementById('wrongEmailModal').classList.add('show');
                            } else {
                                showToast(data.message || 'Failed to send OTP.', 'error');
                            }
                        })
                        .catch(function () {
                            btn.innerHTML = 'Send Verification Code';
                            btn.disabled = false;
                            showToast('Network error. Please try again.', 'error');
                        });
                }

                // ===== STEP 2: Verify OTP =====
                function verifyOtp(e) {
                    e.preventDefault();
                    var otp = '';
                    for (var i = 1; i <= 6; i++) {
                        otp += document.getElementById('otp' + i).value;
                    }

                    if (otp.length !== 6) {
                        showToast('Please enter the complete 6-digit code.', 'error');
                        return;
                    }

                    var btn = document.getElementById('verifyBtn');
                    btn.innerHTML = '<span class="loading-spinner"></span>Verifying...';
                    btn.disabled = true;

                    fetch(contextPath + '/forgot-password', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'action=verifyOtp&otp=' + encodeURIComponent(otp) + '&email=' + encodeURIComponent(emailUsed)
                    })
                        .then(function (r) { return r.json(); })
                        .then(function (data) {
                            btn.innerHTML = 'Verify Code';
                            btn.disabled = false;

                            if (data.success) {
                                clearInterval(timerInterval);
                                showToast('Email verified!', 'success');
                                goToStep(3);
                            } else {
                                showToast(data.message || 'Invalid OTP. Please try again.', 'error');
                                // Clear OTP fields
                                for (var i = 1; i <= 6; i++) {
                                    document.getElementById('otp' + i).value = '';
                                }
                                document.getElementById('otp1').focus();
                            }
                        })
                        .catch(function () {
                            btn.innerHTML = 'Verify Code';
                            btn.disabled = false;
                            showToast('Network error.', 'error');
                        });
                }

                // ===== STEP 3: Reset Password =====
                function resetPassword(e) {
                    e.preventDefault();
                    var newPw = document.getElementById('newPassword').value;
                    var confirmPw = document.getElementById('confirmNewPw').value;

                    if (newPw !== confirmPw) {
                        showToast('Passwords do not match!', 'error');
                        return;
                    }

                    var btn = document.getElementById('resetBtn');
                    btn.innerHTML = '<span class="loading-spinner"></span>Resetting...';
                    btn.disabled = true;

                    fetch(contextPath + '/forgot-password', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'action=resetPassword&newPassword=' + encodeURIComponent(newPw) + '&email=' + encodeURIComponent(emailUsed)
                    })
                        .then(function (r) { return r.json(); })
                        .then(function (data) {
                            btn.innerHTML = 'Reset Password';
                            btn.disabled = false;

                            if (data.success) {
                                showToast('Password reset successful! Redirecting to login...', 'success');
                                setTimeout(function () {
                                    window.location.href = 'login.jsp?success=Password+reset+successful';
                                }, 2000);
                            } else {
                                showToast(data.message || 'Reset failed.', 'error');
                            }
                        })
                        .catch(function () {
                            btn.innerHTML = 'Reset Password';
                            btn.disabled = false;
                            showToast('Network error.', 'error');
                        });
                }

                // ===== Resend OTP =====
                function resendOtp() {
                    if (document.getElementById('resendLink').classList.contains('disabled')) return;
                    sendOtpForEmail(emailUsed);
                }

                function sendOtpForEmail(email) {
                    fetch(contextPath + '/forgot-password', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'action=sendOtp&email=' + encodeURIComponent(email)
                    })
                        .then(function (r) { return r.json(); })
                        .then(function (data) {
                            if (data.success) {
                                showToast('New OTP sent!', 'success');
                                startTimer(300);
                                // Clear old OTP
                                for (var i = 1; i <= 6; i++) {
                                    document.getElementById('otp' + i).value = '';
                                }
                                document.getElementById('otp1').focus();
                            } else {
                                showToast(data.message || 'Failed to resend.', 'error');
                            }
                        });
                }

                // ===== Step Navigation =====
                function goToStep(num) {
                    document.querySelectorAll('.step').forEach(function (s) { s.classList.remove('active'); });
                    document.getElementById('step' + num).classList.add('active');

                    for (var i = 1; i <= 3; i++) {
                        var dot = document.getElementById('dot' + i);
                        dot.classList.remove('active', 'done');
                        if (i < num) dot.classList.add('done');
                        else if (i === num) dot.classList.add('active');
                    }
                }

                // ===== Timer =====
                function startTimer(seconds) {
                    clearInterval(timerInterval);
                    var remaining = seconds;
                    var resendLink = document.getElementById('resendLink');
                    resendLink.classList.add('disabled');

                    timerInterval = setInterval(function () {
                        remaining--;
                        var mins = Math.floor(remaining / 60);
                        var secs = remaining % 60;
                        document.getElementById('countdown').textContent =
                            String(mins).padStart(2, '0') + ':' + String(secs).padStart(2, '0');

                        if (remaining <= 0) {
                            clearInterval(timerInterval);
                            document.getElementById('timerDisplay').innerHTML =
                                'Code expired. <a class="resend-link" id="resendLink" onclick="resendOtp()">Resend code</a>';
                        }

                        // Enable resend after 30s
                        if (remaining <= 270) {
                            resendLink.classList.remove('disabled');
                        }
                    }, 1000);
                }

                // ===== Helpers =====
                function maskEmail(email) {
                    var parts = email.split('@');
                    var name = parts[0];
                    var masked = name[0] + '***' + name[name.length - 1];
                    return masked + '@' + parts[1];
                }

                function showToast(msg, type) {
                    var t = document.getElementById('toastFp');
                    t.textContent = (type === 'success' ? '✅ ' : '⚠️ ') + msg;
                    t.className = 'toast-fp ' + type + ' show';
                    setTimeout(function () { t.classList.remove('show'); }, 4000);
                }

                function closeModal() {
                    document.getElementById('wrongEmailModal').classList.remove('show');
                }

                function retryWithCorrectedEmail() {
                    var corrected = document.getElementById('correctedEmail').value.trim();
                    if (!corrected) {
                        showToast('Please enter a valid email.', 'error');
                        return;
                    }
                    closeModal();
                    document.getElementById('recoveryEmail').value = corrected;
                    emailUsed = corrected;
                    document.getElementById('emailForm').dispatchEvent(new Event('submit'));
                }

                function checkStrength(pw) {
                    var bar = document.getElementById('strengthBar');
                    bar.className = 'password-strength-bar';
                    if (pw.length >= 8 && /[A-Z]/.test(pw) && /[0-9]/.test(pw) && /[^A-Za-z0-9]/.test(pw)) {
                        bar.classList.add('strength-strong');
                    } else if (pw.length >= 6) {
                        bar.classList.add('strength-medium');
                    } else if (pw.length > 0) {
                        bar.classList.add('strength-weak');
                    }
                }
            </script>
            <script src="${pageContext.request.contextPath}/js/password-toggle.js"></script>
        </body>

        </html>