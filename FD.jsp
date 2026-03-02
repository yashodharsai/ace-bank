<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Fixed Deposits | AceBank</title>
            <meta name="description"
                content="Explore AceBank Fixed Deposit plans with competitive interest rates and calculate your returns.">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <script src="${pageContext.request.contextPath}/js/theme.js"></script>
            <style>
                .fd-page {
                    max-width: 1100px;
                    margin: 0 auto;
                    padding: 2rem;
                }

                .fd-page-header {
                    text-align: center;
                    margin-bottom: 2.5rem;
                    padding: 2.5rem;
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    position: relative;
                    overflow: hidden;
                }

                .fd-page-header::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, #10b981, #06b6d4, #6366f1);
                }

                .fd-page-header .header-icon {
                    font-size: 3.5rem;
                    margin-bottom: 0.75rem;
                }

                .fd-page-header h1 {
                    font-size: 2rem;
                    font-weight: 800;
                    color: var(--text-primary);
                    margin-bottom: 0.5rem;
                }

                .fd-page-header p {
                    font-size: 0.95rem;
                    color: var(--text-muted);
                    max-width: 500px;
                    margin: 0 auto;
                }

                .fd-plans-grid {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 1.25rem;
                    margin-bottom: 2rem;
                }

                .fd-plan-card {
                    background: var(--bg-card);
                    border: 2px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 1.5rem;
                    cursor: pointer;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .fd-plan-card::after {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, #10b981, #06b6d4);
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .fd-plan-card:hover {
                    border-color: rgba(16, 185, 129, 0.4);
                    transform: translateY(-5px);
                    box-shadow: 0 12px 36px rgba(16, 185, 129, 0.12);
                }

                .fd-plan-card:hover::after {
                    opacity: 1;
                }

                .fd-plan-card.active {
                    border-color: #10b981;
                    background: rgba(16, 185, 129, 0.06);
                    box-shadow: 0 0 30px rgba(16, 185, 129, 0.18);
                }

                .fd-plan-card.active::after {
                    opacity: 1;
                }

                .plan-icon {
                    font-size: 2.5rem;
                    margin-bottom: 0.75rem;
                }

                .fd-plan-card h3 {
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.25rem;
                }

                .fd-plan-card>p {
                    font-size: 0.78rem;
                    color: var(--text-muted);
                    margin-bottom: 1rem;
                }

                .plan-rate {
                    font-size: 1.6rem;
                    font-weight: 900;
                    color: #10b981;
                    background: rgba(16, 185, 129, 0.1);
                    border: 1px solid rgba(16, 185, 129, 0.2);
                    border-radius: var(--radius-md);
                    padding: 0.5rem 1rem;
                    margin-bottom: 1rem;
                    display: inline-block;
                }

                .plan-rate small {
                    font-size: 0.75rem;
                    font-weight: 500;
                    color: var(--text-muted);
                }

                .plan-features {
                    list-style: none;
                    padding: 0;
                    text-align: left;
                }

                .plan-features li {
                    font-size: 0.78rem;
                    color: var(--text-secondary);
                    padding: 0.3rem 0;
                    border-top: 1px solid rgba(255, 255, 255, 0.05);
                    display: flex;
                    align-items: center;
                    gap: 0.4rem;
                }

                .plan-features li::before {
                    content: '✓';
                    color: #10b981;
                    font-weight: 700;
                    font-size: 0.85rem;
                }

                .select-badge {
                    display: none;
                    position: absolute;
                    top: 0.75rem;
                    right: 0.75rem;
                    background: #10b981;
                    color: #fff;
                    font-size: 0.65rem;
                    font-weight: 700;
                    padding: 0.2rem 0.5rem;
                    border-radius: 999px;
                }

                .fd-plan-card.active .select-badge {
                    display: block;
                }

                /* Rate table */
                .fd-table-section {
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 2rem;
                    margin-bottom: 2rem;
                    overflow-x: auto;
                }

                .fd-table-section h2 {
                    font-size: 1.1rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 1.25rem;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .fd-rate-tbl {
                    width: 100%;
                    border-collapse: collapse;
                }

                .fd-rate-tbl thead th {
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: #10b981;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                    padding: 0.75rem 1rem;
                    text-align: center;
                    border-bottom: 2px solid rgba(16, 185, 129, 0.2);
                    white-space: nowrap;
                    background: rgba(16, 185, 129, 0.04);
                }

                .fd-rate-tbl thead th:first-child {
                    text-align: left;
                }

                .fd-rate-tbl tbody td {
                    font-size: 0.85rem;
                    color: var(--text-secondary);
                    padding: 0.75rem 1rem;
                    text-align: center;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.04);
                    transition: background 0.2s;
                }

                .fd-rate-tbl tbody td:first-child {
                    text-align: left;
                    color: var(--text-primary);
                    font-weight: 500;
                }

                .fd-rate-tbl tbody tr:hover td {
                    background: rgba(16, 185, 129, 0.04);
                }

                .fd-rate-tbl .best-row td {
                    background: rgba(16, 185, 129, 0.07) !important;
                    font-weight: 700;
                    color: var(--text-primary) !important;
                }

                .fd-rate-tbl .best-row td:first-child::after {
                    content: ' 🔥';
                    font-size: 0.75rem;
                }

                /* Calculator */
                .fd-calc-section {
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 2rem;
                    margin-bottom: 2rem;
                    position: relative;
                    overflow: hidden;
                }

                .fd-calc-section::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, #10b981, #06b6d4, #6366f1);
                }

                .fd-calc-section h2 {
                    font-size: 1.1rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.4rem;
                }

                .fd-calc-subtitle {
                    font-size: 0.85rem;
                    color: var(--text-muted);
                    margin-bottom: 1.75rem;
                }

                .fd-calc-subtitle strong {
                    color: #10b981;
                }

                .fd-calc-grid {
                    display: grid;
                    grid-template-columns: 1.2fr 1fr;
                    gap: 2.5rem;
                    align-items: start;
                }

                .fd-sliders {
                    display: flex;
                    flex-direction: column;
                    gap: 1.75rem;
                }

                .slider-grp {
                    display: flex;
                    flex-direction: column;
                    gap: 0.6rem;
                }

                .slider-lbl-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .slider-lbl-row label {
                    font-size: 0.78rem;
                    font-weight: 600;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .slider-val {
                    font-size: 0.95rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    background: rgba(16, 185, 129, 0.1);
                    border: 1px solid rgba(16, 185, 129, 0.2);
                    padding: 0.2rem 0.75rem;
                    border-radius: var(--radius-sm);
                }

                .fd-slider-green {
                    -webkit-appearance: none;
                    appearance: none;
                    width: 100%;
                    height: 6px;
                    border-radius: 999px;
                    background: linear-gradient(to right, #10b981 0%, #10b981 var(--fill, 33%), rgba(255, 255, 255, 0.08) var(--fill, 33%), rgba(255, 255, 255, 0.08) 100%);
                    outline: none;
                    cursor: pointer;
                    transition: background 0.1s;
                }

                .fd-slider-green::-webkit-slider-thumb {
                    -webkit-appearance: none;
                    width: 20px;
                    height: 20px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #34d399, #10b981);
                    border: 3px solid var(--bg-secondary);
                    box-shadow: 0 0 10px rgba(16, 185, 129, 0.5);
                    cursor: grab;
                    transition: all 0.2s;
                }

                .fd-slider-green::-webkit-slider-thumb:hover {
                    transform: scale(1.15);
                }

                .slider-range-lbl {
                    display: flex;
                    justify-content: space-between;
                    font-size: 0.7rem;
                    color: var(--text-muted);
                    margin-top: -0.2rem;
                }

                /* Results panel */
                .fd-results-panel {
                    display: flex;
                    flex-direction: column;
                    gap: 1rem;
                }

                .fd-res-card {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 1rem 1.2rem;
                    border-radius: var(--radius-md);
                    border: 1px solid transparent;
                    transition: transform 0.2s;
                }

                .fd-res-card:hover {
                    transform: translateX(4px);
                }

                .fd-res-card.invested {
                    background: rgba(99, 102, 241, 0.07);
                    border-color: rgba(99, 102, 241, 0.15);
                }

                .fd-res-card.earned {
                    background: rgba(245, 158, 11, 0.07);
                    border-color: rgba(245, 158, 11, 0.15);
                }

                .fd-res-card.maturity {
                    background: rgba(16, 185, 129, 0.08);
                    border-color: rgba(16, 185, 129, 0.25);
                    box-shadow: 0 4px 16px rgba(16, 185, 129, 0.1);
                }

                .res-label {
                    font-size: 0.78rem;
                    font-weight: 600;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .res-value {
                    font-size: 1.15rem;
                    font-weight: 800;
                    color: var(--text-primary);
                }

                .fd-res-card.maturity .res-value {
                    font-size: 1.4rem;
                    color: #10b981;
                }

                .growth-bar {
                    display: flex;
                    height: 12px;
                    border-radius: 999px;
                    overflow: hidden;
                    background: rgba(255, 255, 255, 0.05);
                }

                .gb-principal {
                    background: linear-gradient(90deg, #6366f1, #818cf8);
                    transition: width 0.5s cubic-bezier(0.4, 0, 0.2, 1);
                    border-radius: 999px 0 0 999px;
                }

                .gb-interest {
                    background: linear-gradient(90deg, #f59e0b, #fbbf24);
                    transition: width 0.5s cubic-bezier(0.4, 0, 0.2, 1);
                    border-radius: 0 999px 999px 0;
                }

                .growth-legend {
                    display: flex;
                    justify-content: center;
                    gap: 1.5rem;
                    font-size: 0.75rem;
                    color: var(--text-muted);
                    margin-top: 0.5rem;
                }

                .gl-dot {
                    display: inline-block;
                    width: 8px;
                    height: 8px;
                    border-radius: 50%;
                    margin-right: 0.3rem;
                    vertical-align: middle;
                }

                .gl-p {
                    background: #6366f1;
                }

                .gl-i {
                    background: #f59e0b;
                }

                /* Contact CTA */
                .fd-contact-cta {
                    background: linear-gradient(135deg, rgba(16, 185, 129, 0.08), rgba(99, 102, 241, 0.08));
                    border: 1px solid rgba(16, 185, 129, 0.2);
                    border-radius: var(--radius-xl);
                    padding: 2.5rem;
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .fd-contact-cta::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, #10b981, #6366f1);
                }

                .cta-icon {
                    font-size: 2.5rem;
                    margin-bottom: 0.75rem;
                }

                .fd-contact-cta h3 {
                    font-size: 1.3rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.5rem;
                }

                .fd-contact-cta p {
                    font-size: 0.9rem;
                    color: var(--text-secondary);
                    margin-bottom: 0.5rem;
                }

                .cta-badge {
                    display: inline-block;
                    background: rgba(16, 185, 129, 0.12);
                    border: 1px solid rgba(16, 185, 129, 0.25);
                    color: #10b981;
                    border-radius: 999px;
                    font-size: 0.8rem;
                    padding: 0.35rem 1rem;
                    margin-bottom: 1.5rem;
                }

                .btn-cta-primary {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 0.85rem 2.5rem;
                    font-size: 1rem;
                    font-weight: 700;
                    color: #fff;
                    background: linear-gradient(135deg, #10b981, #059669);
                    border: none;
                    border-radius: var(--radius-md);
                    cursor: pointer;
                    font-family: 'Inter', sans-serif;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    box-shadow: 0 4px 20px rgba(16, 185, 129, 0.35);
                }

                .btn-cta-primary:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 8px 30px rgba(16, 185, 129, 0.45);
                }

                /* Modal */
                .modal-overlay {
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.75);
                    backdrop-filter: blur(10px);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 9999;
                    opacity: 0;
                    visibility: hidden;
                    transition: all 0.3s ease;
                }

                .modal-overlay.open {
                    opacity: 1;
                    visibility: visible;
                }

                .modal-box {
                    background: var(--bg-secondary);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 0;
                    width: 90%;
                    max-width: 460px;
                    box-shadow: 0 30px 70px rgba(0, 0, 0, 0.5);
                    transform: scale(0.88) translateY(24px);
                    transition: transform 0.35s cubic-bezier(0.34, 1.56, 0.64, 1);
                    overflow: hidden;
                }

                .modal-overlay.open .modal-box {
                    transform: scale(1) translateY(0);
                }

                .modal-top-bar {
                    height: 5px;
                    background: linear-gradient(90deg, #10b981, #06b6d4, #6366f1, #8b5cf6);
                }

                .modal-body {
                    padding: 2rem 2rem 2rem;
                }

                .modal-close-btn {
                    position: absolute;
                    top: 0.9rem;
                    right: 1rem;
                    width: 30px;
                    height: 30px;
                    border-radius: 50%;
                    background: var(--bg-glass);
                    border: 1px solid var(--border-color);
                    color: var(--text-secondary);
                    font-size: 0.9rem;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    transition: all 0.2s;
                    position: relative;
                    margin-left: auto;
                    margin-bottom: 1rem;
                }

                .modal-close-btn:hover {
                    background: rgba(239, 68, 68, 0.15);
                    color: #ef4444;
                    border-color: #ef4444;
                }

                .modal-header {
                    text-align: center;
                    margin-bottom: 1.5rem;
                }

                .modal-emoji {
                    font-size: 3rem;
                    margin-bottom: 0.5rem;
                    display: block;
                }

                .modal-header h2 {
                    font-size: 1.4rem;
                    font-weight: 800;
                    color: var(--text-primary);
                    margin-bottom: 0.3rem;
                }

                .modal-subtitle {
                    font-size: 0.85rem;
                    color: var(--text-muted);
                    margin-bottom: 0.85rem;
                }

                .modal-guarantee {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.4rem;
                    background: rgba(16, 185, 129, 0.1);
                    border: 1px solid rgba(16, 185, 129, 0.2);
                    color: #10b981;
                    border-radius: 999px;
                    font-size: 0.78rem;
                    padding: 0.4rem 1rem;
                }

                .form-grp {
                    margin-bottom: 1rem;
                }

                .form-grp label {
                    display: block;
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                    margin-bottom: 0.4rem;
                }

                .form-grp input {
                    width: 100%;
                    padding: 0.75rem 1rem;
                    font-size: 0.9rem;
                    font-family: 'Inter', sans-serif;
                    background: var(--bg-glass);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-sm);
                    color: var(--text-primary);
                    outline: none;
                    transition: all 0.25s;
                }

                .form-grp input:focus {
                    border-color: #10b981;
                    box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.15);
                    background: rgba(16, 185, 129, 0.04);
                }

                .btn-submit-modal {
                    width: 100%;
                    padding: 0.85rem;
                    font-size: 0.95rem;
                    font-weight: 700;
                    font-family: 'Inter', sans-serif;
                    color: #fff;
                    background: linear-gradient(135deg, #10b981, #059669);
                    border: none;
                    border-radius: var(--radius-sm);
                    cursor: pointer;
                    margin-top: 0.5rem;
                    transition: all 0.3s;
                    box-shadow: 0 4px 16px rgba(16, 185, 129, 0.3);
                }

                .btn-submit-modal:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 24px rgba(16, 185, 129, 0.4);
                }

                /* Back link */
                .back-link {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.4rem;
                    color: var(--text-secondary);
                    font-size: 0.9rem;
                    font-weight: 500;
                    margin-bottom: 1.5rem;
                    transition: color 0.2s;
                }

                .back-link:hover {
                    color: #10b981;
                }

                @media (max-width: 900px) {
                    .fd-plans-grid {
                        grid-template-columns: repeat(2, 1fr);
                    }

                    .fd-calc-grid {
                        grid-template-columns: 1fr;
                    }
                }

                @media (max-width: 550px) {
                    .fd-plans-grid {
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
                        <a href="${pageContext.request.contextPath}/fd" class="sidebar-nav-item active">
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
                    <div class="fd-page fade-in-up">
                        <a href="${pageContext.request.contextPath}/home" class="back-link">← Back to Dashboard</a>

                        <!-- Header -->
                        <div class="fd-page-header">
                            <div class="header-icon">💎</div>
                            <h1>Fixed Deposit Portal</h1>
                            <p>Secure, high-yield fixed deposits with guaranteed returns. Choose the plan that fits your
                                goals.
                            </p>
                        </div>

                        <!-- Plan Cards -->
                        <div class="fd-plans-grid">
                            <!-- Regular FD -->
                            <div class="fd-plan-card" id="plan-regular" onclick="selectPlan('regular')">
                                <span class="select-badge">SELECTED</span>
                                <div class="plan-icon">🏦</div>
                                <h3>Regular FD</h3>
                                <p>Standard fixed deposit for everyone</p>
                                <div class="plan-rate">7.10%<small> p.a.</small></div>
                                <ul class="plan-features">
                                    <li>Min ₹10,000</li>
                                    <li>7 days – 10 years</li>
                                    <li>Monthly / Quarterly payout</li>
                                    <li>Auto-renewal option</li>
                                </ul>
                            </div>
                            <!-- Tax Saver FD -->
                            <div class="fd-plan-card" id="plan-taxsaver" onclick="selectPlan('taxsaver')">
                                <span class="select-badge">SELECTED</span>
                                <div class="plan-icon">🛡️</div>
                                <h3>Tax Saver FD</h3>
                                <p>Save tax under Section 80C</p>
                                <div class="plan-rate">7.25%<small> p.a.</small></div>
                                <ul class="plan-features">
                                    <li>Min ₹10,000 – Max ₹1.5L</li>
                                    <li>5-year mandatory lock-in</li>
                                    <li>₹1.5L tax deduction 80C</li>
                                    <li>Lump-sum payout at maturity</li>
                                </ul>
                            </div>
                            <!-- Senior Citizen FD -->
                            <div class="fd-plan-card" id="plan-senior" onclick="selectPlan('senior')">
                                <span class="select-badge">SELECTED</span>
                                <div class="plan-icon">👴</div>
                                <h3>Senior Citizen FD</h3>
                                <p>Extra benefits for 60+ customers</p>
                                <div class="plan-rate">7.60%<small> p.a.</small></div>
                                <ul class="plan-features">
                                    <li>Min ₹10,000</li>
                                    <li>7 days – 10 years</li>
                                    <li>+0.50% extra over regular rate</li>
                                    <li>Monthly interest payout</li>
                                </ul>
                            </div>
                            <!-- Flexi FD -->
                            <div class="fd-plan-card" id="plan-flexi" onclick="selectPlan('flexi')">
                                <span class="select-badge">SELECTED</span>
                                <div class="plan-icon">⚡</div>
                                <h3>Flexi FD</h3>
                                <p>Withdraw anytime without penalties</p>
                                <div class="plan-rate">6.75%<small> p.a.</small></div>
                                <ul class="plan-features">
                                    <li>Min ₹25,000</li>
                                    <li>1 year – 5 years</li>
                                    <li>Partial withdrawal up to 50%</li>
                                    <li>No premature penalty</li>
                                </ul>
                            </div>
                        </div>

                        <!-- Rate Comparison Table -->
                        <div class="fd-table-section fade-in-up">
                            <h2>📊 Interest Rate Comparison</h2>
                            <table class="fd-rate-tbl">
                                <thead>
                                    <tr>
                                        <th>Tenure</th>
                                        <th>🏦 Regular</th>
                                        <th>🛡️ Tax Saver</th>
                                        <th>👴 Senior</th>
                                        <th>⚡ Flexi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>7 – 45 Days</td>
                                        <td>4.50%</td>
                                        <td>—</td>
                                        <td>5.00%</td>
                                        <td>—</td>
                                    </tr>
                                    <tr>
                                        <td>46 – 180 Days</td>
                                        <td>5.50%</td>
                                        <td>—</td>
                                        <td>6.00%</td>
                                        <td>—</td>
                                    </tr>
                                    <tr>
                                        <td>181 Days – 1 Year</td>
                                        <td>6.50%</td>
                                        <td>—</td>
                                        <td>7.00%</td>
                                        <td>6.25%</td>
                                    </tr>
                                    <tr>
                                        <td>1 – 2 Years</td>
                                        <td>6.85%</td>
                                        <td>—</td>
                                        <td>7.35%</td>
                                        <td>6.50%</td>
                                    </tr>
                                    <tr>
                                        <td>2 – 3 Years</td>
                                        <td>7.00%</td>
                                        <td>—</td>
                                        <td>7.50%</td>
                                        <td>6.65%</td>
                                    </tr>
                                    <tr class="best-row">
                                        <td>3 – 5 Years</td>
                                        <td><strong>7.10%</strong></td>
                                        <td><strong>7.25%</strong></td>
                                        <td><strong>7.60%</strong></td>
                                        <td><strong>6.75%</strong></td>
                                    </tr>
                                    <tr>
                                        <td>5 – 10 Years</td>
                                        <td>6.90%</td>
                                        <td>—</td>
                                        <td>7.40%</td>
                                        <td>—</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <!-- FD Calculator -->
                        <div class="fd-calc-section fade-in-up">
                            <h2>🧮 FD Returns Calculator</h2>
                            <p class="fd-calc-subtitle">Selected Plan: <strong id="calcPlanLabel">Regular FD @ 7.10%
                                    p.a.</strong></p>
                            <div class="fd-calc-grid">
                                <div class="fd-sliders">
                                    <div class="slider-grp">
                                        <div class="slider-lbl-row">
                                            <label>Deposit Amount</label>
                                            <span class="slider-val" id="fdAmtDisplay">₹1,00,000</span>
                                        </div>
                                        <input type="range" class="fd-slider-green" id="fdAmt" min="10000"
                                            max="10000000" step="10000" value="100000" oninput="calcFD()" />
                                        <div class="slider-range-lbl"><span>₹10K</span><span>₹1 Cr</span></div>
                                    </div>
                                    <div class="slider-grp">
                                        <div class="slider-lbl-row">
                                            <label>Tenure</label>
                                            <span class="slider-val" id="fdTenureDisplay">3 Years</span>
                                        </div>
                                        <input type="range" class="fd-slider-green" id="fdTenure" min="1" max="10"
                                            step="1" value="3" oninput="calcFD()" />
                                        <div class="slider-range-lbl"><span>1 Year</span><span>10 Years</span></div>
                                    </div>
                                </div>
                                <div class="fd-results-panel">
                                    <div class="fd-res-card invested">
                                        <span class="res-label">Invested Amount</span>
                                        <span class="res-value" id="resInvested">₹1,00,000</span>
                                    </div>
                                    <div class="fd-res-card earned">
                                        <span class="res-label">Interest Earned</span>
                                        <span class="res-value" id="resEarned">₹0</span>
                                    </div>
                                    <div class="fd-res-card maturity">
                                        <span class="res-label">Maturity Amount</span>
                                        <span class="res-value" id="resMaturity">₹0</span>
                                    </div>
                                    <div class="growth-bar">
                                        <div class="gb-principal" id="gbP" style="width:70%"></div>
                                        <div class="gb-interest" id="gbI" style="width:30%"></div>
                                    </div>
                                    <div class="growth-legend">
                                        <span><span class="gl-dot gl-p"></span>Principal</span>
                                        <span><span class="gl-dot gl-i"></span>Interest</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Contact CTA -->
                        <div class="fd-contact-cta fade-in-up">
                            <div class="cta-icon">💼</div>
                            <h3>Ready to Open a Fixed Deposit?</h3>
                            <p>Our banking experts will guide you through the process.</p>
                            <div class="cta-badge">⏱️ Response within 24–48 hours</div>
                            <br>
                            <button class="btn-cta-primary" onclick="openModal()">
                                ✉️ &nbsp;Get in Touch
                            </button>
                        </div>
                    </div>

                    <!-- Contact Modal -->
                    <div class="modal-overlay" id="modalOverlay" onclick="handleOverlayClick(event)">
                        <div class="modal-box">
                            <div class="modal-top-bar"></div>
                            <div class="modal-body" style="position:relative;">
                                <button class="modal-close-btn" onclick="closeModal()">✕</button>
                                <div class="modal-header">
                                    <span class="modal-emoji">📧</span>
                                    <h2>Get Expert Assistance</h2>
                                    <p class="modal-subtitle">Interested in our Fixed Deposit plans</p>
                                    <span class="modal-guarantee">🕐 Dedicated person allocated within
                                        <strong>&nbsp;24–48
                                            hours</strong></span>
                                </div>
                                <form onsubmit="submitForm(event)">
                                    <div class="form-grp">
                                        <label for="m-name">👤 Full Name</label>
                                        <input type="text" id="m-name" placeholder="Enter your full name" required />
                                    </div>
                                    <div class="form-grp">
                                        <label for="m-phone">📱 Phone Number</label>
                                        <input type="tel" id="m-phone" placeholder="10-digit mobile number"
                                            pattern="[0-9]{10}" required />
                                    </div>
                                    <div class="form-grp">
                                        <label for="m-email">✉️ Email Address</label>
                                        <input type="email" id="m-email" placeholder="your@email.com" required />
                                    </div>
                                    <button type="submit" class="btn-submit-modal" id="modalSubmitBtn">Send Request
                                        ✉️</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <script>
                        var FD_RATES = { regular: 7.10, taxsaver: 7.25, senior: 7.60, flexi: 6.75 };
                        var FD_NAMES = { regular: 'Regular FD', taxsaver: 'Tax Saver FD', senior: 'Senior Citizen FD', flexi: 'Flexi FD' };
                        var currentPlan = 'regular';

                        function fmt(n) { return '₹' + Math.round(n).toLocaleString('en-IN'); }

                        function setFill(el) {
                            var pct = ((el.value - el.min) / (el.max - el.min)) * 100;
                            el.style.setProperty('--fill', pct + '%');
                        }

                        function selectPlan(plan) {
                            currentPlan = plan;
                            Object.keys(FD_RATES).forEach(function (p) {
                                document.getElementById('plan-' + p).classList.toggle('active', p === plan);
                            });
                            document.getElementById('calcPlanLabel').textContent = FD_NAMES[plan] + ' @ ' + FD_RATES[plan].toFixed(2) + '% p.a.';
                            calcFD();
                            document.querySelector('.fd-calc-section').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                        }

                        function calcFD() {
                            var P = parseFloat(document.getElementById('fdAmt').value);
                            var years = parseInt(document.getElementById('fdTenure').value);
                            var rate = FD_RATES[currentPlan];
                            var n = 4; // quarterly compounding
                            var maturity = P * Math.pow(1 + (rate / 100) / n, n * years);
                            var interest = maturity - P;
                            var pPct = (P / maturity) * 100;
                            var iPct = (interest / maturity) * 100;

                            document.getElementById('fdAmtDisplay').textContent = fmt(P);
                            document.getElementById('fdTenureDisplay').textContent = years + (years === 1 ? ' Year' : ' Years');
                            document.getElementById('resInvested').textContent = fmt(P);
                            document.getElementById('resEarned').textContent = fmt(interest);
                            document.getElementById('resMaturity').textContent = fmt(maturity);
                            document.getElementById('gbP').style.width = pPct.toFixed(1) + '%';
                            document.getElementById('gbI').style.width = iPct.toFixed(1) + '%';

                            setFill(document.getElementById('fdAmt'));
                            setFill(document.getElementById('fdTenure'));
                        }

                        // Init
                        window.addEventListener('DOMContentLoaded', function () {
                            selectPlan('regular');
                            calcFD();
                        });

                        // Modal
                        function openModal() {
                            document.getElementById('modalOverlay').classList.add('open');
                            document.body.style.overflow = 'hidden';
                        }
                        function closeModal() {
                            document.getElementById('modalOverlay').classList.remove('open');
                            document.body.style.overflow = '';
                        }
                        function handleOverlayClick(e) {
                            if (e.target === document.getElementById('modalOverlay')) closeModal();
                        }
                        function submitForm(e) {
                            e.preventDefault();
                            var name = document.getElementById('m-name').value;
                            var phone = document.getElementById('m-phone').value;
                            var email = document.getElementById('m-email').value;
                            var btn = document.getElementById('modalSubmitBtn');

                            // Show loading state
                            btn.disabled = true;
                            btn.textContent = '⏳ Sending...';
                            btn.style.opacity = '0.7';

                            // Build form data
                            var formData = new URLSearchParams();
                            formData.append('name', name);
                            formData.append('phone', phone);
                            formData.append('email', email);
                            formData.append('loanType', FD_NAMES[currentPlan]);

                            fetch('${pageContext.request.contextPath}/loan', {
                                method: 'POST',
                                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                                body: formData.toString()
                            })
                                .then(function (res) { return res.json(); })
                                .then(function (data) {
                                    if (data.success) {
                                        btn.textContent = '✅ Request Sent!';
                                        btn.style.background = 'linear-gradient(135deg, #059669, #10b981)';
                                        btn.style.opacity = '1';
                                        // Reset form
                                        document.getElementById('m-name').value = '';
                                        document.getElementById('m-phone').value = '';
                                        document.getElementById('m-email').value = '';
                                        setTimeout(function () {
                                            btn.textContent = 'Send Request ✉️';
                                            btn.style.background = '';
                                            btn.disabled = false;
                                            closeModal();
                                        }, 2500);
                                    } else {
                                        btn.textContent = '❌ ' + (data.message || 'Failed to send');
                                        btn.style.background = 'linear-gradient(135deg, #dc2626, #ef4444)';
                                        btn.style.opacity = '1';
                                        setTimeout(function () {
                                            btn.textContent = 'Send Request ✉️';
                                            btn.style.background = '';
                                            btn.disabled = false;
                                        }, 3000);
                                    }
                                })
                                .catch(function (err) {
                                    btn.textContent = '❌ Network Error';
                                    btn.style.background = 'linear-gradient(135deg, #dc2626, #ef4444)';
                                    btn.style.opacity = '1';
                                    setTimeout(function () {
                                        btn.textContent = 'Send Request ✉️';
                                        btn.style.background = '';
                                        btn.disabled = false;
                                    }, 3000);
                                });
                        }
                    </script>
                </div>
            </div>
        </body>

        </html>