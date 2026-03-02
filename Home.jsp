<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Dashboard | AceBank</title>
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
                        <a href="${pageContext.request.contextPath}/home" class="sidebar-nav-item active">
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
                        <a href="${pageContext.request.contextPath}/profile" class="sidebar-nav-item">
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
                    <main class="container fade-in-up">
                        <div class="welcome-header">
                            <h1>Hello, ${sessionScope.firstName} 👋</h1>
                            <p style="display: flex; align-items: center; gap: 0.5rem; margin-top: 0.3rem;">
                                Account: <span class="acc-badge" id="accountBadge">${sessionScope.accountNumber}</span>
                                <button onclick="copyAccountNo()"
                                    style="background: none; border: none; cursor: pointer; color: var(--text-muted); font-size: 1.1rem; padding: 0; display: inline-flex; align-items: center; justify-content: center; width: 24px; height: 24px; border-radius: 4px; transition: all 0.2s ease;"
                                    title="Copy Account Number"
                                    onmouseover="this.style.color='var(--text-primary)'; this.style.background='var(--bg-glass)'"
                                    onmouseout="this.style.color='var(--text-muted)'; this.style.background='none'">📋</button>
                            </p>
                        </div>

                        <div class="dashboard-grid">
                            <%-- 1. Balance Card --%>
                                <div class="card card-balance-display fade-in-up stagger-1">
                                    <div class="card-header">
                                        <div class="icon">💰</div>
                                        <h3>Total Balance</h3>
                                    </div>
                                    <div class="balance-amount">₹ <span
                                            id="balance-counter">${sessionScope.balance}</span></div>
                                    <p class="balance-subtitle">Available for withdrawal</p>
                                </div>

                                <%-- 2. Deposit Card --%>
                                    <div class="card card-deposit fade-in-up stagger-2">
                                        <div class="card-header">
                                            <div class="icon">📥</div>
                                            <h3>Deposit</h3>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/home" method="POST">
                                            <div class="form-control">
                                                <input type="text" name="deposit" placeholder="Amount to Deposit (₹)"
                                                    pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                            </div>
                                            <button type="submit" class="btn-deposit">Deposit Now</button>
                                        </form>
                                    </div>

                                    <%-- 3. Transfer Card --%>
                                        <div class="card card-transfer fade-in-up stagger-3">
                                            <div class="card-header">
                                                <div class="icon">📤</div>
                                                <h3>Transfer</h3>
                                            </div>
                                            <form action="${pageContext.request.contextPath}/home" method="POST">
                                                <div class="form-control">
                                                    <input type="text" name="toAccount"
                                                        placeholder="Recipient Account No." pattern="[0-9]+"
                                                        inputmode="numeric" required />
                                                </div>
                                                <div class="form-control">
                                                    <input type="text" name="toAmount" placeholder="Amount (₹)"
                                                        pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                                </div>
                                                <button type="submit" class="btn-transfer">Transfer Now</button>
                                            </form>
                                        </div>

                                        <%-- 4. Withdraw Card --%>
                                            <div class="card card-withdraw fade-in-up stagger-4">
                                                <div class="card-header">
                                                    <div class="icon">💸</div>
                                                    <h3>Withdraw</h3>
                                                </div>
                                                <form action="${pageContext.request.contextPath}/home" method="POST">
                                                    <div class="form-control">
                                                        <input type="text" name="withdraw"
                                                            placeholder="Amount to Withdraw (₹)"
                                                            pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                                    </div>
                                                    <button type="submit" class="btn-withdraw">Withdraw Now</button>
                                                </form>
                                            </div>
                        </div>

                        <%-- Transactions Table --%>
                            <section class="transactions-section fade-in-up">
                                <div class="transactions-header">
                                    <h3>📋 Recent Transactions</h3>
                                </div>

                                <c:choose>
                                    <c:when test="${not empty sessionScope.transactionDetailsList}">
                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>Date</th>
                                                    <th>Type</th>
                                                    <th>Reference</th>
                                                    <th>Amount</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                                                    <tr>
                                                        <td>${tx.createdAt()}</td>
                                                        <td>
                                                            <span
                                                                class="badge-${tx.txType().toLowerCase()}">${tx.txType()}</span>
                                                        </td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${tx.txType() == 'TRANSFER'}">
                                                                    <span class="ref-text">
                                                                        ${tx.senderAccount() ==
                                                                        sessionScope.accountNumber ? 'To' : 'From'}
                                                                        ${tx.senderAccount() ==
                                                                        sessionScope.accountNumber ?
                                                                        tx.receiverAccount() : tx.senderAccount()}
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="remark-text">${tx.remark()}</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td>₹${tx.amount()}</td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="empty-state">
                                            <div class="empty-icon">📭</div>
                                            <p>No transactions yet. Make your first deposit!</p>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </section>
                    </main>
                </div>
            </div>

            <%-- Toast notification --%>
                <div id="toast" class="toast"></div>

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

                    // Copy account number
                    function copyAccountNo() {
                        var accNo = document.getElementById('accountBadge').innerText;
                        navigator.clipboard.writeText(accNo).then(function () {
                            showToast("Account number copied!", "success");
                        }).catch(function () {
                            showToast("Failed to copy", "error");
                        });
                    }

                    // Update slider fill (if any sliders are present)
                    function updateFill(el) {
                        var pct = ((el.value - el.min) / (el.max - el.min)) * 100;
                        el.style.setProperty('--fill', pct + '%');
                    }
                </script>

        </body>

        </html>