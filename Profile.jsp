<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Profile | AceBank</title>
            <meta name="description" content="Manage your AceBank profile and account settings.">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <script src="${pageContext.request.contextPath}/js/theme.js"></script>
            <style>
                .profile-container {
                    max-width: 700px;
                    margin: 2rem auto;
                    padding: 0 2rem;
                }

                .profile-header {
                    text-align: center;
                    margin-bottom: 2.5rem;
                }

                .profile-avatar {
                    width: 100px;
                    height: 100px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, var(--accent-primary), var(--accent-cyan));
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 2.5rem;
                    margin: 0 auto 1rem;
                    box-shadow: 0 8px 32px var(--accent-glow);
                    border: 3px solid rgba(99, 102, 241, 0.3);
                }

                .profile-header h1 {
                    font-size: 1.8rem;
                    font-weight: 700;
                    color: var(--text-primary);
                }

                .profile-header p {
                    color: var(--text-secondary);
                    font-size: 0.9rem;
                    margin-top: 0.3rem;
                }

                .profile-card {
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 2rem;
                    backdrop-filter: blur(12px);
                    box-shadow: var(--shadow-lg);
                    position: relative;
                    overflow: hidden;
                    margin-bottom: 1.5rem;
                }

                .profile-card::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, var(--accent-primary), var(--accent-cyan));
                }

                .profile-card h3 {
                    font-size: 1.1rem;
                    font-weight: 600;
                    color: var(--text-primary);
                    margin-bottom: 1.5rem;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .profile-field {
                    display: flex;
                    flex-direction: column;
                    gap: 0.4rem;
                    margin-bottom: 1.2rem;
                }

                .profile-field label {
                    font-size: 0.8rem;
                    font-weight: 500;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .profile-field input {
                    width: 100%;
                    padding: 0.75rem 1rem;
                    background: var(--bg-glass);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-sm);
                    color: var(--text-primary);
                    font-size: 0.95rem;
                    font-family: 'Inter', sans-serif;
                    transition: all 0.25s ease;
                    outline: none;
                }

                .profile-field input:focus {
                    border-color: var(--accent-primary);
                    box-shadow: 0 0 0 3px var(--accent-glow);
                    background: rgba(99, 102, 241, 0.05);
                }

                .profile-field input[readonly] {
                    opacity: 0.6;
                    cursor: not-allowed;
                }

                .profile-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1rem;
                }

                .btn-save {
                    width: 100%;
                    padding: 0.8rem;
                    background: linear-gradient(135deg, var(--accent-primary), #4f46e5);
                    border: none;
                    border-radius: var(--radius-sm);
                    color: #fff;
                    font-size: 0.95rem;
                    font-weight: 600;
                    font-family: 'Inter', sans-serif;
                    cursor: pointer;
                    transition: all 0.3s ease;
                    box-shadow: 0 2px 12px var(--accent-glow);
                    margin-top: 0.5rem;
                }

                .btn-save:hover {
                    transform: translateY(-1px);
                    box-shadow: 0 4px 20px var(--accent-glow);
                }

                .btn-change-pw {
                    width: 100%;
                    padding: 0.8rem;
                    background: linear-gradient(135deg, var(--accent-amber), #d97706);
                    border: none;
                    border-radius: var(--radius-sm);
                    color: #fff;
                    font-size: 0.95rem;
                    font-weight: 600;
                    font-family: 'Inter', sans-serif;
                    cursor: pointer;
                    transition: all 0.3s ease;
                    box-shadow: 0 2px 12px rgba(245, 158, 11, 0.3);
                    margin-top: 0.5rem;
                }

                .btn-change-pw:hover {
                    transform: translateY(-1px);
                    box-shadow: 0 4px 20px rgba(245, 158, 11, 0.4);
                }

                .back-link {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.4rem;
                    color: var(--text-secondary);
                    font-size: 0.9rem;
                    font-weight: 500;
                    margin-bottom: 1.5rem;
                    transition: color 0.2s ease;
                }

                .back-link:hover {
                    color: var(--accent-secondary);
                }

                @media (max-width: 600px) {
                    .profile-row {
                        grid-template-columns: 1fr;
                    }
                }
            </style>
        </head>

        <body>
            <div class="app-layout">
                <aside class="sidebar">
                    <div class="sidebar-logo">
                        <h1>Ace<span>Bank</span></h1>
                    </div>

                    <nav class="sidebar-nav">
                        <a href="${pageContext.request.contextPath}/home" class="sidebar-nav-item">
                            <i>🏠</i> <span>Home</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/graph" class="sidebar-nav-item">
                            <i>📊</i> <span>Live Graph</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/fd" class="sidebar-nav-item">
                            <i>💎</i> <span>FD</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/loan" class="sidebar-nav-item">
                            <i>🏦</i> <span>Loan</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/profile" class="sidebar-nav-item active">
                            <i>👤</i> <span>Profile</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/Logout" class="sidebar-nav-item">
                            <i>⏋</i> <span>Logout</span>
                        </a>
                    </nav>

                    <div class="sidebar-footer">
                        <button id="theme-toggle" aria-label="Toggle theme">☀️</button>
                    </div>
                </aside>

                <div class="main-content">

                    <!-- Toast notifications -->
                    <div id="toast" class="toast"></div>

                    <div class="profile-container fade-in-up">
                        <a href="${pageContext.request.contextPath}/home" class="back-link">← Back to Dashboard</a>

                        <div class="profile-header">
                            <div class="profile-avatar">👤</div>
                            <h1>${sessionScope.firstName} ${sessionScope.lastName}</h1>
                            <p>Account: <span class="acc-badge">${sessionScope.accountNumber}</span></p>
                        </div>

                        <!-- Personal Information Card -->
                        <div class="profile-card fade-in-up stagger-1">
                            <h3>👤 Personal Information</h3>
                            <form id="profileForm" action="${pageContext.request.contextPath}/profile" method="POST">
                                <input type="hidden" name="action" value="updateProfile">

                                <div class="profile-row">
                                    <div class="profile-field">
                                        <label for="firstName">First Name</label>
                                        <input type="text" id="firstName" name="firstName"
                                            value="${sessionScope.firstName}" required>
                                    </div>
                                    <div class="profile-field">
                                        <label for="lastName">Last Name</label>
                                        <input type="text" id="lastName" name="lastName"
                                            value="${sessionScope.lastName}" required>
                                    </div>
                                </div>

                                <div class="profile-field">
                                    <label for="email">Email Address</label>
                                    <input type="email" id="email" name="email" value="${sessionScope.email}" required>
                                </div>

                                <div class="profile-field">
                                    <label for="accountNo">Account Number</label>
                                    <input type="text" id="accountNo" value="${sessionScope.accountNumber}" readonly>
                                </div>

                                <button type="submit" class="btn-save">💾 Save Changes</button>
                            </form>
                        </div>

                        <!-- Change Password Card -->
                        <div class="profile-card fade-in-up stagger-2">
                            <h3>🔐 Change Password</h3>
                            <form id="passwordForm" action="${pageContext.request.contextPath}/profile" method="POST">
                                <input type="hidden" name="action" value="changePassword">

                                <div class="profile-field">
                                    <label for="currentPw">Current Password</label>
                                    <input type="password" id="currentPw" name="currentPassword"
                                        placeholder="Enter current password" required>
                                </div>

                                <div class="profile-row">
                                    <div class="profile-field">
                                        <label for="newPw">New Password</label>
                                        <input type="password" id="newPw" name="newPassword"
                                            placeholder="Enter new password" required minlength="6">
                                    </div>
                                    <div class="profile-field">
                                        <label for="confirmPw">Confirm Password</label>
                                        <input type="password" id="confirmPw" name="confirmPassword"
                                            placeholder="Confirm new password" required minlength="6">
                                    </div>
                                </div>

                                <button type="submit" class="btn-change-pw">🔑 Update Password</button>
                            </form>
                        </div>
                    </div>

                    <script>
                        // Show toast from URL params
                        (function () {
                            var params = new URLSearchParams(window.location.search);
                            var msg = params.get('success') || params.get('error');
                            var type = params.get('success') ? 'success' : (params.get('error') ? 'error' : null);

                            if (msg && type) {
                                showToast(decodeURIComponent(msg), type);
                                // Clean URL
                                window.history.replaceState({}, document.title, window.location.pathname);
                            }
                        })();

                        function showToast(message, type) {
                            var toast = document.getElementById('toast');
                            toast.textContent = (type === 'success' ? '✅ ' : '⚠️ ') + message;
                            toast.className = 'toast toast-' + type + ' show';
                            setTimeout(function () {
                                toast.classList.remove('show');
                            }, 4000);
                        }

                        // Client-side password match validation
                        document.getElementById('passwordForm').addEventListener('submit', function (e) {
                            var newPw = document.getElementById('newPw').value;
                            var confirmPw = document.getElementById('confirmPw').value;
                            if (newPw !== confirmPw) {
                                e.preventDefault();
                                showToast('Passwords do not match!', 'error');
                            }
                        });
                    </script>
                </div>
            </div>
        </body>

        </html>