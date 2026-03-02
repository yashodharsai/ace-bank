<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en" data-theme="dark">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Get Started | AceBank</title>
        <meta name="description" content="Create your AceBank account and start managing your money smarter.">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        <script src="${pageContext.request.contextPath}/js/theme.js"></script>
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
                        <li><a href="index.jsp"
                                style="font-weight: 500; color: var(--text-secondary); text-decoration: none;">Home</a>
                        </li>
                        <li><a href="login.jsp" class="btn-primary">Login</a></li>
                    </ul>
                </nav>
            </header>

            <main class="auth-card fade-in-up stagger-1">
                <div class="auth-header">
                    <h2>Create Account</h2>
                    <p>Join thousands of users managing money smarter.</p>
                </div>

                <form action="signup" method="POST" id="signup-form">
                    <div class="name-row">
                        <div id="firstName-group" class="form-control">
                            <label for="firstName">First Name</label>
                            <input type="text" name="firstName" id="firstName" placeholder="John" required>
                        </div>
                        <div id="lastName-group" class="form-control">
                            <label for="lastName">Last Name</label>
                            <input type="text" name="lastName" id="lastName" placeholder="Doe" required>
                        </div>
                    </div>

                    <div id="aadhar-group" class="form-control">
                        <label for="aadharNumber">Aadhaar Number</label>
                        <input type="text" name="aadharNumber" id="aadharNumber" placeholder="1234 5678 9012" required
                            maxlength="12" pattern="\d{12}" title="Enter 12-digit Aadhaar number">
                    </div>

                    <div id="email-group" class="form-control">
                        <label for="email">Email Address</label>
                        <input type="email" name="email" id="email" placeholder="you@example.com" required>
                    </div>

                    <div id="password-group" class="form-control">
                        <label for="password">Password</label>
                        <input type="password" name="password" id="password" placeholder="Min. 10 characters" required
                            minlength="10">
                    </div>

                    <button type="submit" id="submit-btn">Create Account</button>
                </form>

                <p>
                    Already have an account? <a href="login.jsp">Login here</a>
                </p>
            </main>
        </div>

    </body>

    </html>