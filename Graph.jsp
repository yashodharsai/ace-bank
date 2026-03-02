<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="en" data-theme="dark">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Live Analytics | AceBank</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                <script src="${pageContext.request.contextPath}/js/theme.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                <style>
                    .graph-page {
                        max-width: 1100px;
                        margin: 0 auto;
                        padding: 2rem;
                    }

                    .graph-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 2rem;
                    }

                    .graph-title h1 {
                        font-size: 1.75rem;
                        font-weight: 800;
                        color: var(--text-primary);
                    }

                    .graph-title p {
                        color: var(--text-muted);
                        font-size: 0.9rem;
                    }

                    .analytics-grid {
                        display: grid;
                        grid-template-columns: 2fr 1fr;
                        gap: 2rem;
                        margin-bottom: 2rem;
                    }

                    .chart-container {
                        background: var(--bg-card);
                        border: 1px solid var(--border-color);
                        border-radius: var(--radius-xl);
                        padding: 2rem;
                        position: relative;
                        min-height: 450px;
                        backdrop-filter: blur(12px);
                        box-shadow: var(--shadow-lg);
                    }

                    .chart-container::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        right: 0;
                        height: 4px;
                        background: linear-gradient(90deg, var(--accent-primary), var(--accent-cyan));
                        border-radius: var(--radius-xl) var(--radius-xl) 0 0;
                    }

                    .stats-panel {
                        display: flex;
                        flex-direction: column;
                        gap: 1.5rem;
                    }

                    .stat-mini-card {
                        background: var(--bg-card);
                        border: 1px solid var(--border-color);
                        border-radius: var(--radius-lg);
                        padding: 1.5rem;
                        display: flex;
                        flex-direction: column;
                        gap: 0.5rem;
                    }

                    .stat-mini-card.accent {
                        border-left: 4px solid var(--accent-primary);
                    }

                    .stat-mini-card.success {
                        border-left: 4px solid var(--accent-green);
                    }

                    .stat-mini-card.danger {
                        border-left: 4px solid var(--accent-red);
                    }

                    .stat-label {
                        font-size: 0.75rem;
                        font-weight: 600;
                        color: var(--text-muted);
                        text-transform: uppercase;
                        letter-spacing: 1px;
                    }

                    .stat-value {
                        font-size: 1.75rem;
                        font-weight: 800;
                        color: var(--text-primary);
                    }

                    .stat-meta {
                        font-size: 0.8rem;
                        color: var(--text-secondary);
                    }

                    .back-link {
                        display: inline-flex;
                        align-items: center;
                        gap: 0.5rem;
                        color: var(--text-secondary);
                        font-weight: 500;
                        margin-bottom: 1.5rem;
                        transition: color 0.2s;
                    }

                    .back-link:hover {
                        color: var(--accent-primary);
                    }

                    @media (max-width: 900px) {
                        .analytics-grid {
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
                            <a href="${pageContext.request.contextPath}/graph" class="sidebar-nav-item active">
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
                        <div class="graph-page fade-in-up">
                            <a href="${pageContext.request.contextPath}/home" class="back-link">← Back to Dashboard</a>

                            <header class="graph-header">
                                <div class="graph-title">
                                    <h1>Financial Analytics</h1>
                                    <p>Visualizing your wealth journey and transaction trends.</p>
                                </div>
                            </header>

                            <div class="analytics-grid">
                                <div class="chart-container">
                                    <canvas id="balanceChart"></canvas>
                                </div>

                                <div class="stats-panel">
                                    <div class="stat-mini-card accent fade-in-up stagger-1">
                                        <span class="stat-label">Net Wealth</span>
                                        <span class="stat-value">₹${sessionScope.balance}</span>
                                        <span class="stat-meta">Current liquidity</span>
                                    </div>

                                    <div class="stat-mini-card success fade-in-up stagger-2">
                                        <span class="stat-label">Total Deposits</span>
                                        <span class="stat-value" id="totalDeposits">₹0</span>
                                        <span class="stat-meta">In-flow trend</span>
                                    </div>

                                    <div class="stat-mini-card danger fade-in-up stagger-3">
                                        <span class="stat-label">Total Spends</span>
                                        <span class="stat-value" id="totalSpends">₹0</span>
                                        <span class="stat-meta">Out-flow behavior</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        // Data passed from backend
                        const rawTransactions = [
                            <c:forEach var="tx" items="${sessionScope.transactionDetailsList}" varStatus="status">
                                {
                                    type: '${tx.txType()}',
                                amount: ${tx.amount()},
                                date: '${tx.createdAt()}',
                                isSender: ${tx.senderAccount() == sessionScope.accountNumber}
                    }<c:if test="${!status.last}">,</c:if>
                            </c:forEach>
                        ];

                        const currentBalance = ${ sessionScope.balance };

                        // Process data for graph
                        // We want to show balance history. rawTransactions are likely desc order (newest first).
                        // Let's reverse them to process forwards.
                        const txs = [...rawTransactions].reverse();

                        let runningBalance = currentBalance;
                        // First pass: Calculate initial balance by reversing all transactions from current
                        rawTransactions.forEach(tx => {
                            if (tx.type === 'DEPOSIT') {
                                runningBalance -= tx.amount;
                            } else if (tx.type === 'WITHDRAWAL') {
                                runningBalance += tx.amount;
                            } else if (tx.type === 'TRANSFER') {
                                if (tx.isSender) {
                                    runningBalance += tx.amount;
                                } else {
                                    runningBalance -= tx.amount;
                                }
                            }
                        });

                        const labels = ['Initial'];
                        const dataPoints = [runningBalance];

                        let totalDep = 0;
                        let totalSpend = 0;

                        txs.forEach(tx => {
                            if (tx.type === 'DEPOSIT') {
                                runningBalance += tx.amount;
                                totalDep += tx.amount;
                            } else if (tx.type === 'WITHDRAWAL') {
                                runningBalance -= tx.amount;
                                totalSpend += tx.amount;
                            } else if (tx.type === 'TRANSFER') {
                                if (tx.isSender) {
                                    runningBalance -= tx.amount;
                                    totalSpend += tx.amount;
                                } else {
                                    runningBalance += tx.amount;
                                    totalDep += tx.amount;
                                }
                            }
                            labels.push(tx.date.split('T')[0]); // Simple date YYYY-MM-DD
                            dataPoints.push(runningBalance);
                        });

                        // Update UI stats
                        document.getElementById('totalDeposits').textContent = '₹' + totalDep.toLocaleString();
                        document.getElementById('totalSpends').textContent = '₹' + totalSpend.toLocaleString();

                        // Render Chart
                        const ctx = document.getElementById('balanceChart').getContext('2d');
                        const isDark = document.documentElement.getAttribute('data-theme') === 'dark';

                        const gradient = ctx.createLinearGradient(0, 0, 0, 400);
                        gradient.addColorStop(0, 'rgba(99, 102, 241, 0.4)');
                        gradient.addColorStop(1, 'rgba(99, 102, 241, 0)');

                        new Chart(ctx, {
                            type: 'line',
                            data: {
                                labels: labels,
                                datasets: [{
                                    label: 'Account Balance',
                                    data: dataPoints,
                                    borderColor: '#6366f1',
                                    borderWidth: 3,
                                    pointBackgroundColor: '#6366f1',
                                    pointBorderColor: isDark ? '#111827' : '#fff',
                                    pointBorderWidth: 2,
                                    pointRadius: 4,
                                    pointHoverRadius: 6,
                                    tension: 0.4,
                                    fill: true,
                                    backgroundColor: gradient
                                }]
                            },
                            options: {
                                responsive: true,
                                maintainAspectRatio: false,
                                plugins: {
                                    legend: { display: false },
                                    tooltip: {
                                        backgroundColor: isDark ? '#1f2937' : '#fff',
                                        titleColor: isDark ? '#f3f4f6' : '#111827',
                                        bodyColor: isDark ? '#9ca3af' : '#4b5563',
                                        borderColor: 'rgba(99, 102, 241, 0.2)',
                                        borderWidth: 1,
                                        padding: 12,
                                        displayColors: false,
                                        callbacks: {
                                            label: function (context) {
                                                return ' Balance: ₹' + context.parsed.y.toLocaleString();
                                            }
                                        }
                                    }
                                },
                                scales: {
                                    x: {
                                        grid: { display: false },
                                        ticks: {
                                            color: isDark ? '#64748b' : '#94a3b8',
                                            font: { size: 10 }
                                        }
                                    },
                                    y: {
                                        grid: {
                                            color: isDark ? 'rgba(255,255,255,0.05)' : 'rgba(0,0,0,0.05)',
                                            drawBorder: false
                                        },
                                        ticks: {
                                            color: isDark ? '#64748b' : '#94a3b8',
                                            font: { size: 11 },
                                            callback: value => '₹' + (value >= 1000 ? (value / 1000) + 'k' : value)
                                        }
                                    }
                                }
                            }
                        });
                    });
                </script>
            </body>

            </html>