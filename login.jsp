<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Login | AceBank</title>
            <meta name="description" content="Login to your AceBank account to manage your finances.">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <script src="${pageContext.request.contextPath}/js/theme.js"></script>
        </head>

        <body>
            <div class="auth-wrapper fade-in-up">

                <header class="auth-header-bar">
                    <h1>Ace<span>Bank</span></h1>
                    <button id="theme-toggle" aria-label="Toggle theme">☀️</button>
                </header>

                <main class="auth-card fade-in-up stagger-1">
                    <div class="auth-header">
                        <h2>Welcome Back</h2>
                        <p>Sign in with your email address or account number.</p>
                    </div>

                    <c:if test="${param.error == 'invalid'}">
                        <div class="error-banner"
                            style="background: rgba(239,68,68,0.15); border: 1px solid rgba(239,68,68,0.4); color: #fca5a5; padding: 12px 16px; border-radius: 8px; margin-bottom: 16px; font-size: 0.9rem; text-align: center;">
                            ⚠️ Invalid credentials. Please check your email/account number and password.
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'system'}">
                        <div class="error-banner"
                            style="background: rgba(239,68,68,0.15); border: 1px solid rgba(239,68,68,0.4); color: #fca5a5; padding: 12px 16px; border-radius: 8px; margin-bottom: 16px; font-size: 0.9rem; text-align: center;">
                            ⚠️ A system error occurred. Please try again later.
                        </div>
                    </c:if>

                    <form action="Login" method="POST">

                        <!-- Login Method Toggle -->
                        <div class="login-toggle" id="loginToggle">
                            <button type="button" class="active" data-mode="account" id="toggleAccount">🏦 Account
                                Number</button>
                            <button type="button" data-mode="email" id="toggleEmail">✉️ Email Address</button>
                        </div>

                        <div class="form-control has-icon">
                            <label for="credential" id="credentialLabel">Account Number</label>
                            <span class="credential-icon" id="credentialIcon">🏦</span>
                            <input type="text" id="credential" name="credential" required
                                placeholder="Enter Account Number" autocomplete="username">
                        </div>

                        <div class="form-control">
                            <label for="pass">Password</label>
                            <input type="password" id="pass" name="password" required placeholder="••••••••">
                        </div>

                        <div>
                            <input type="checkbox" name="rememberMe" id="remember">
                            <label for="remember">Remember Me</label>
                        </div>

                        <a href="ForgotPassword.jsp">Forgot Password?</a>

                        <button type="submit">Login to Account</button>
                    </form>

                    <p>
                        New to Ace Bank? <a href="sign-up.jsp">Create an account</a>
                    </p>
                </main>
            </div>

            <script>
                (function () {
                    const toggleAccount = document.getElementById('toggleAccount');
                    const toggleEmail = document.getElementById('toggleEmail');
                    const credentialInput = document.getElementById('credential');
                    const credentialLabel = document.getElementById('credentialLabel');
                    const credentialIcon = document.getElementById('credentialIcon');

                    function setMode(mode) {
                        if (mode === 'email') {
                            toggleEmail.classList.add('active');
                            toggleAccount.classList.remove('active');
                            credentialInput.type = 'email';
                            credentialInput.placeholder = 'Enter Email Address';
                            credentialLabel.textContent = 'Email Address';
                            credentialIcon.textContent = '✉️';
                        } else {
                            toggleAccount.classList.add('active');
                            toggleEmail.classList.remove('active');
                            credentialInput.type = 'text';
                            credentialInput.placeholder = 'Enter Account Number';
                            credentialLabel.textContent = 'Account Number';
                            credentialIcon.textContent = '🏦';
                        }
                        credentialInput.value = '';
                        credentialInput.focus();
                    }

                    toggleAccount.addEventListener('click', function () { setMode('account'); });
                    toggleEmail.addEventListener('click', function () { setMode('email'); });
                })();
            </script>

        </body>

        </html>