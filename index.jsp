<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en" data-theme="dark">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>AceBank — Banking Made Easy</title>
        <meta name="description"
            content="Join over 40,000 people who open an Ace Bank account every week. Manage, spend, and save your money with ease.">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        <script src="${pageContext.request.contextPath}/js/theme.js"></script>
    </head>

    <body>
        <div class="app-layout">
            <aside class="sidebar">
                <div class="sidebar-logo">
                    <h1>Ace<span>Bank</span></h1>
                </div>

                <nav class="sidebar-nav">
                    <a href="${pageContext.request.contextPath}/index.jsp" class="sidebar-nav-item active">
                        <i>🌐</i> <span>Landing</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/login.jsp" class="sidebar-nav-item">
                        <i>🔑</i> <span>Login</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/sign-up.jsp" class="sidebar-nav-item">
                        <i>✨</i> <span>Get Started</span>
                    </a>
                </nav>

                <div class="sidebar-footer">
                    <button id="theme-toggle" aria-label="Toggle theme">☀️</button>
                </div>
            </aside>

            <div class="main-content">
                <main class="hero-section">
                    <section class="hero-content fade-in-up">
                        <span class="hero-badge">Trusted by 2M+ Users</span>
                        <h1>Banking Made <span class="highlight">Easy</span></h1>
                        <p>Join over 40,000 people who open an Ace Bank account every week. Manage, spend, and save your
                            money with ease.</p>

                        <div class="hero-actions">
                            <a href="${pageContext.request.contextPath}/sign-up.jsp" class="btn-primary">Open
                                Account</a>
                            <a href="#features" class="btn-secondary">View Features</a>
                        </div>
                    </section>

                    <figure class="hero-visual">
                        <div class="hero-card fade-in-up stagger-2">
                            <div class="card-label">Your Balance</div>
                            <div class="card-balance"><span>₹ </span>1,24,500<span>.00</span></div>
                            <div class="card-stats">
                                <div class="stat-item">
                                    <div class="stat-label">Income</div>
                                    <div class="stat-value">+₹48,200</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-label">Savings</div>
                                    <div class="stat-value">₹32,100</div>
                                </div>
                            </div>
                        </div>
                    </figure>
                </main>

                <!-- Features Section -->
                <section id="features" class="features-section">
                    <div class="features-container">
                        <div class="features-header">
                            <span class="hero-badge">Why Choose Us</span>
                            <h2>Everything you need to <span class="highlight">manage your money</span></h2>
                            <p>Powerful features designed for modern banking, built with security and simplicity in
                                mind.</p>
                        </div>
                        <div class="features-grid">
                            <div class="feature-card">
                                <div class="feature-icon feature-icon-green">🔒</div>
                                <h3>Bank-Grade Security</h3>
                                <p>Your data is protected with 256-bit encryption and multi-factor authentication. We
                                    never
                                    compromise on your safety.</p>
                            </div>

                            <div class="feature-card">
                                <div class="feature-icon feature-icon-indigo">⚡</div>
                                <h3>Instant Transfers</h3>
                                <p>Send money to anyone in seconds. Our real-time transfer system ensures your funds
                                    arrive
                                    without delay.</p>
                            </div>

                            <div class="feature-card">
                                <div class="feature-icon feature-icon-cyan">📊</div>
                                <h3>Smart Analytics</h3>
                                <p>Track your spending and savings with detailed transaction history and visual insights
                                    on
                                    your dashboard.</p>
                            </div>

                            <div class="feature-card">
                                <div class="feature-icon feature-icon-amber">💳</div>
                                <h3>Zero Fee Account</h3>
                                <p>Open a savings account with zero maintenance charges. No hidden fees, no minimum
                                    balance
                                    requirements.</p>
                            </div>

                            <div class="feature-card">
                                <div class="feature-icon feature-icon-rose">📱</div>
                                <h3>Access Anywhere</h3>
                                <p>Bank from your phone, tablet, or computer. Our responsive design works seamlessly on
                                    every device.</p>
                            </div>

                            <div class="feature-card">
                                <div class="feature-icon feature-icon-purple">🏦</div>
                                <h3>Easy Loan Access</h3>
                                <p>Apply for personal and business loans directly from your dashboard with quick
                                    approval
                                    and low interest rates.</p>
                            </div>
                        </div>
                    </div>
                </section>


                <!-- Footer -->
                <footer class="site-footer">
                    <div class="footer-content">
                        <h1>Ace<span>Bank</span></h1>
                        <p>&copy; 2026 AceBank. All rights reserved. Built with ❤️ for smarter banking.</p>
                    </div>
                </footer>
            </div>
        </div>

        <script>
            // Animate feature cards into view on scroll
            document.addEventListener('DOMContentLoaded', function () {
                var cards = document.querySelectorAll('.feature-card');
                if ('IntersectionObserver' in window) {
                    var observer = new IntersectionObserver(function (entries) {
                        entries.forEach(function (entry, index) {
                            if (entry.isIntersecting) {
                                // Stagger the animation
                                setTimeout(function () {
                                    entry.target.classList.add('visible');
                                }, index * 100);
                                observer.unobserve(entry.target);
                            }
                        });
                    }, { threshold: 0.1 });
                    cards.forEach(function (card) { observer.observe(card); });
                } else {
                    // Fallback: just show them all
                    cards.forEach(function (card) { card.classList.add('visible'); });
                }
            });
        </script>

    </body>

    </html>