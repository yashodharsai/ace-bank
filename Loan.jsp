<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en" data-theme="dark">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Loan Services | AceBank</title>
            <meta name="description"
                content="Explore AceBank Loan plans — Home, Business and Study loans with EMI calculator.">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <script src="${pageContext.request.contextPath}/js/theme.js"></script>
            <style>
                .loan-page {
                    max-width: 1100px;
                    margin: 0 auto;
                    padding: 2rem;
                }

                .loan-page-header {
                    text-align: center;
                    margin-bottom: 2.5rem;
                    padding: 2.5rem;
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    position: relative;
                    overflow: hidden;
                }

                .loan-page-header::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, #a855f7, #6366f1, #06b6d4);
                }

                .loan-page-header .header-icon {
                    font-size: 3.5rem;
                    margin-bottom: 0.75rem;
                }

                .loan-page-header h1 {
                    font-size: 2rem;
                    font-weight: 800;
                    color: var(--text-primary);
                    margin-bottom: 0.5rem;
                }

                .loan-page-header p {
                    font-size: 0.95rem;
                    color: var(--text-muted);
                    max-width: 500px;
                    margin: 0 auto;
                }

                /* Loan Type Cards */
                .loan-types-grid {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 1.25rem;
                    margin-bottom: 2rem;
                }

                .loan-type-card {
                    background: var(--bg-card);
                    border: 2px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 1.75rem;
                    cursor: pointer;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .loan-type-card::after {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    opacity: 0;
                    transition: opacity 0.3s;
                }

                .loan-type-card.home-card::after {
                    background: linear-gradient(90deg, #6366f1, #8b5cf6);
                }

                .loan-type-card.biz-card::after {
                    background: linear-gradient(90deg, #f59e0b, #f97316);
                }

                .loan-type-card.edu-card::after {
                    background: linear-gradient(90deg, #06b6d4, #10b981);
                }

                .loan-type-card:hover {
                    transform: translateY(-5px);
                    box-shadow: 0 12px 36px rgba(168, 85, 247, 0.12);
                }

                .loan-type-card:hover::after {
                    opacity: 1;
                }

                .loan-type-card.active {
                    background: rgba(168, 85, 247, 0.07);
                    box-shadow: 0 0 30px rgba(168, 85, 247, 0.15);
                }

                .loan-type-card.active::after {
                    opacity: 1;
                }

                .loan-type-card.home-card.active {
                    border-color: #8b5cf6;
                }

                .loan-type-card.biz-card.active {
                    border-color: #f59e0b;
                    background: rgba(245, 158, 11, 0.06);
                    box-shadow: 0 0 30px rgba(245, 158, 11, 0.12);
                }

                .loan-type-card.edu-card.active {
                    border-color: #06b6d4;
                    background: rgba(6, 182, 212, 0.06);
                    box-shadow: 0 0 30px rgba(6, 182, 212, 0.12);
                }

                .loan-card-icon {
                    font-size: 2.5rem;
                    margin-bottom: 0.75rem;
                }

                .loan-type-card h3 {
                    font-size: 1.05rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.25rem;
                }

                .loan-type-card>p {
                    font-size: 0.8rem;
                    color: var(--text-muted);
                    margin-bottom: 1rem;
                }

                .loan-type-rate {
                    font-size: 1.6rem;
                    font-weight: 900;
                    padding: 0.5rem 1rem;
                    border-radius: var(--radius-md);
                    display: inline-block;
                    margin-bottom: 1rem;
                }

                .home-rate {
                    color: #a855f7;
                    background: rgba(168, 85, 247, 0.1);
                    border: 1px solid rgba(168, 85, 247, 0.2);
                }

                .biz-rate {
                    color: #f59e0b;
                    background: rgba(245, 158, 11, 0.1);
                    border: 1px solid rgba(245, 158, 11, 0.2);
                }

                .edu-rate {
                    color: #06b6d4;
                    background: rgba(6, 182, 212, 0.1);
                    border: 1px solid rgba(6, 182, 212, 0.2);
                }

                .loan-type-rate small {
                    font-size: 0.75rem;
                    font-weight: 500;
                    color: var(--text-muted);
                }

                .loan-type-features {
                    list-style: none;
                    padding: 0;
                    text-align: left;
                }

                .loan-type-features li {
                    font-size: 0.78rem;
                    color: var(--text-secondary);
                    padding: 0.3rem 0;
                    border-top: 1px solid rgba(255, 255, 255, 0.05);
                    display: flex;
                    align-items: center;
                    gap: 0.4rem;
                }

                .loan-type-features li::before {
                    content: '✓';
                    font-weight: 700;
                    font-size: 0.85rem;
                }

                .home-card .loan-type-features li::before {
                    color: #a855f7;
                }

                .biz-card .loan-type-features li::before {
                    color: #f59e0b;
                }

                .edu-card .loan-type-features li::before {
                    color: #06b6d4;
                }

                .select-tag {
                    display: none;
                    position: absolute;
                    top: 0.75rem;
                    right: 0.75rem;
                    font-size: 0.65rem;
                    font-weight: 700;
                    padding: 0.2rem 0.5rem;
                    border-radius: 999px;
                    color: #fff;
                }

                .loan-type-card.active .select-tag {
                    display: block;
                }

                .home-card .select-tag {
                    background: #8b5cf6;
                }

                .biz-card .select-tag {
                    background: #f59e0b;
                }

                .edu-card .select-tag {
                    background: #06b6d4;
                }

                /* EMI Calculator */
                .emi-calc-section {
                    background: var(--bg-card);
                    border: 1px solid var(--border-color);
                    border-radius: var(--radius-xl);
                    padding: 2rem;
                    margin-bottom: 2rem;
                    position: relative;
                    overflow: hidden;
                }

                .emi-calc-section::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, #a855f7, #6366f1, #06b6d4);
                }

                .emi-calc-section h2 {
                    font-size: 1.1rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.4rem;
                }

                .emi-calc-subtitle {
                    font-size: 0.85rem;
                    color: var(--text-muted);
                    margin-bottom: 1.75rem;
                }

                .emi-calc-subtitle strong {
                    color: #a855f7;
                }

                .emi-calc-grid {
                    display: grid;
                    grid-template-columns: 1.2fr 1fr;
                    gap: 2.5rem;
                    align-items: start;
                }

                .emi-sliders {
                    display: flex;
                    flex-direction: column;
                    gap: 1.75rem;
                }

                .s-grp {
                    display: flex;
                    flex-direction: column;
                    gap: 0.6rem;
                }

                .s-lbl-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .s-lbl-row label {
                    font-size: 0.78rem;
                    font-weight: 600;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .s-val {
                    font-size: 0.95rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    background: rgba(168, 85, 247, 0.1);
                    border: 1px solid rgba(168, 85, 247, 0.2);
                    padding: 0.2rem 0.75rem;
                    border-radius: var(--radius-sm);
                }

                .loan-slider {
                    -webkit-appearance: none;
                    appearance: none;
                    width: 100%;
                    height: 6px;
                    border-radius: 999px;
                    background: linear-gradient(to right, #a855f7 0%, #a855f7 var(--fill, 33%), rgba(255, 255, 255, 0.08) var(--fill, 33%), rgba(255, 255, 255, 0.08) 100%);
                    outline: none;
                    cursor: pointer;
                    transition: background 0.1s;
                }

                .loan-slider::-webkit-slider-thumb {
                    -webkit-appearance: none;
                    width: 20px;
                    height: 20px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, #c084fc, #a855f7);
                    border: 3px solid var(--bg-secondary);
                    box-shadow: 0 0 10px rgba(168, 85, 247, 0.5);
                    cursor: grab;
                    transition: all 0.2s;
                }

                .loan-slider::-webkit-slider-thumb:hover {
                    transform: scale(1.15);
                }

                .s-range-lbl {
                    display: flex;
                    justify-content: space-between;
                    font-size: 0.7rem;
                    color: var(--text-muted);
                    margin-top: -0.2rem;
                }

                /* EMI Results */
                .emi-results {
                    display: flex;
                    flex-direction: column;
                    gap: 1rem;
                }

                .emi-big {
                    text-align: center;
                    padding: 1.5rem;
                    background: linear-gradient(135deg, rgba(168, 85, 247, 0.08), rgba(99, 102, 241, 0.08));
                    border: 1px solid rgba(168, 85, 247, 0.2);
                    border-radius: var(--radius-md);
                    position: relative;
                    overflow: hidden;
                }

                .emi-big::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 2px;
                    background: linear-gradient(90deg, #a855f7, #06b6d4);
                }

                .emi-big .emi-lbl {
                    display: block;
                    font-size: 0.72rem;
                    font-weight: 600;
                    color: var(--text-muted);
                    text-transform: uppercase;
                    letter-spacing: 1.5px;
                    margin-bottom: 0.4rem;
                }

                .emi-big .emi-num {
                    display: block;
                    font-size: 2rem;
                    font-weight: 800;
                    color: var(--text-primary);
                    letter-spacing: -1px;
                }

                .breakdown {
                    display: flex;
                    flex-direction: column;
                    gap: 0.6rem;
                }

                .bk-item {
                    display: flex;
                    align-items: center;
                    gap: 0.75rem;
                    padding: 0.6rem 0.75rem;
                    background: var(--bg-glass);
                    border-radius: var(--radius-sm);
                    transition: background 0.2s;
                }

                .bk-item:hover {
                    background: rgba(255, 255, 255, 0.05);
                }

                .bk-item.total {
                    background: rgba(168, 85, 247, 0.06);
                    border: 1px solid rgba(168, 85, 247, 0.15);
                }

                .bk-dot {
                    width: 10px;
                    height: 10px;
                    border-radius: 50%;
                    flex-shrink: 0;
                }

                .dp {
                    background: #6366f1;
                    box-shadow: 0 0 6px rgba(99, 102, 241, 0.4);
                }

                .di {
                    background: #f59e0b;
                    box-shadow: 0 0 6px rgba(245, 158, 11, 0.4);
                }

                .dt {
                    background: #a855f7;
                    box-shadow: 0 0 6px rgba(168, 85, 247, 0.4);
                }

                .bk-info {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    flex: 1;
                }

                .bk-lbl {
                    font-size: 0.8rem;
                    color: var(--text-secondary);
                }

                .bk-val {
                    font-size: 0.85rem;
                    font-weight: 700;
                    color: var(--text-primary);
                }

                .visual-bar {
                    display: flex;
                    height: 10px;
                    border-radius: 999px;
                    overflow: hidden;
                    background: rgba(255, 255, 255, 0.04);
                }

                .vb-p {
                    background: linear-gradient(90deg, #6366f1, #818cf8);
                    transition: width 0.5s cubic-bezier(0.4, 0, 0.2, 1);
                    border-radius: 999px 0 0 999px;
                }

                .vb-i {
                    background: linear-gradient(90deg, #f59e0b, #fbbf24);
                    transition: width 0.5s cubic-bezier(0.4, 0, 0.2, 1);
                    border-radius: 0 999px 999px 0;
                }

                .bar-leg {
                    display: flex;
                    justify-content: center;
                    gap: 1.5rem;
                    font-size: 0.75rem;
                    color: var(--text-muted);
                    margin-top: 0.4rem;
                }

                .l-dot {
                    display: inline-block;
                    width: 8px;
                    height: 8px;
                    border-radius: 50%;
                    margin-right: 0.3rem;
                    vertical-align: middle;
                }

                /* Contact CTA */
                .loan-contact-cta {
                    background: linear-gradient(135deg, rgba(168, 85, 247, 0.08), rgba(6, 182, 212, 0.08));
                    border: 1px solid rgba(168, 85, 247, 0.2);
                    border-radius: var(--radius-xl);
                    padding: 2.5rem;
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .loan-contact-cta::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 3px;
                    background: linear-gradient(90deg, #a855f7, #6366f1);
                }

                .cta-icon {
                    font-size: 2.5rem;
                    margin-bottom: 0.75rem;
                }

                .loan-contact-cta h3 {
                    font-size: 1.3rem;
                    font-weight: 700;
                    color: var(--text-primary);
                    margin-bottom: 0.5rem;
                }

                .loan-contact-cta p {
                    font-size: 0.9rem;
                    color: var(--text-secondary);
                    margin-bottom: 0.5rem;
                }

                .cta-badge-loan {
                    display: inline-block;
                    background: rgba(168, 85, 247, 0.1);
                    border: 1px solid rgba(168, 85, 247, 0.2);
                    color: #c084fc;
                    border-radius: 999px;
                    font-size: 0.8rem;
                    padding: 0.35rem 1rem;
                    margin-bottom: 1.5rem;
                }

                .btn-cta-loan {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    padding: 0.85rem 2.5rem;
                    font-size: 1rem;
                    font-weight: 700;
                    color: #fff;
                    background: linear-gradient(135deg, #a855f7, #7c3aed);
                    border: none;
                    border-radius: var(--radius-md);
                    cursor: pointer;
                    font-family: 'Inter', sans-serif;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    box-shadow: 0 4px 20px rgba(168, 85, 247, 0.35);
                }

                .btn-cta-loan:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 8px 30px rgba(168, 85, 247, 0.45);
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
                    background: linear-gradient(90deg, #a855f7, #6366f1, #06b6d4);
                }

                .modal-body {
                    padding: 2rem;
                    position: relative;
                }

                .modal-close-btn {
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
                    background: rgba(168, 85, 247, 0.1);
                    border: 1px solid rgba(168, 85, 247, 0.2);
                    color: #c084fc;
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
                    border-color: #a855f7;
                    box-shadow: 0 0 0 3px rgba(168, 85, 247, 0.15);
                    background: rgba(168, 85, 247, 0.04);
                }

                .btn-submit-modal {
                    width: 100%;
                    padding: 0.85rem;
                    font-size: 0.95rem;
                    font-weight: 700;
                    font-family: 'Inter', sans-serif;
                    color: #fff;
                    background: linear-gradient(135deg, #a855f7, #7c3aed);
                    border: none;
                    border-radius: var(--radius-sm);
                    cursor: pointer;
                    margin-top: 0.5rem;
                    transition: all 0.3s;
                    box-shadow: 0 4px 16px rgba(168, 85, 247, 0.3);
                }

                .btn-submit-modal:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 24px rgba(168, 85, 247, 0.4);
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
                    color: #a855f7;
                }

                @media (max-width: 900px) {
                    .loan-types-grid {
                        grid-template-columns: 1fr;
                    }

                    .emi-calc-grid {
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
                        <a href="${pageContext.request.contextPath}/loan" class="sidebar-nav-item active">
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
                    <div class="loan-page fade-in-up">
                        <a href="${pageContext.request.contextPath}/home" class="back-link">← Back to Dashboard</a>

                        <!-- Header -->
                        <div class="loan-page-header">
                            <div class="header-icon">🏦</div>
                            <h1>Loan Services</h1>
                            <p>Flexible loan options tailored to your needs. Calculate your EMI in seconds.</p>
                        </div>

                        <!-- Loan Type Cards -->
                        <div class="loan-types-grid">
                            <!-- Home Loan -->
                            <div class="loan-type-card home-card" id="ltype-home" onclick="selectLoan('home')">
                                <span class="select-tag">SELECTED</span>
                                <div class="loan-card-icon">🏠</div>
                                <h3>Home Loan</h3>
                                <p>Build or buy your dream home</p>
                                <div class="loan-type-rate home-rate">8.5%<small> p.a.</small></div>
                                <ul class="loan-type-features">
                                    <li>Up to ₹5 Crore</li>
                                    <li>Tenure up to 30 years</li>
                                    <li>Minimal documentation</li>
                                    <li>Tax benefits under 80C & 24B</li>
                                </ul>
                            </div>
                            <!-- Business Loan -->
                            <div class="loan-type-card biz-card" id="ltype-business" onclick="selectLoan('business')">
                                <span class="select-tag">SELECTED</span>
                                <div class="loan-card-icon">💼</div>
                                <h3>Business Loan</h3>
                                <p>Fuel your enterprise growth</p>
                                <div class="loan-type-rate biz-rate">14.0%<small> p.a.</small></div>
                                <ul class="loan-type-features">
                                    <li>Up to ₹2 Crore</li>
                                    <li>Tenure up to 15 years</li>
                                    <li>No collateral required</li>
                                    <li>Quick disbursal</li>
                                </ul>
                            </div>
                            <!-- Study Loan -->
                            <div class="loan-type-card edu-card" id="ltype-study" onclick="selectLoan('study')">
                                <span class="select-tag">SELECTED</span>
                                <div class="loan-card-icon">🎓</div>
                                <h3>Study Loan</h3>
                                <p>Invest in your education</p>
                                <div class="loan-type-rate edu-rate">10.5%<small> p.a.</small></div>
                                <ul class="loan-type-features">
                                    <li>Up to ₹50 Lakh</li>
                                    <li>Tenure up to 15 years</li>
                                    <li>Moratorium during study</li>
                                    <li>Tax benefit (Sec 80E)</li>
                                </ul>
                            </div>
                        </div>

                        <!-- EMI Calculator -->
                        <div class="emi-calc-section fade-in-up">
                            <h2>📊 EMI Calculator</h2>
                            <p class="emi-calc-subtitle">Selected: <strong id="loanTypeLabel">Home Loan @ 8.50%
                                    p.a.</strong>
                            </p>
                            <div class="emi-calc-grid">
                                <div class="emi-sliders">
                                    <div class="s-grp">
                                        <div class="s-lbl-row">
                                            <label>Loan Amount</label>
                                            <span class="s-val" id="lAmt">₹10,00,000</span>
                                        </div>
                                        <input type="range" class="loan-slider" id="lAmtSlider" min="100000"
                                            max="50000000" step="100000" value="1000000" oninput="calcEMI()" />
                                        <div class="s-range-lbl"><span>₹1L</span><span>₹5 Cr</span></div>
                                    </div>
                                    <div class="s-grp">
                                        <div class="s-lbl-row">
                                            <label>Tenure</label>
                                            <span class="s-val" id="lTenure">10 Years</span>
                                        </div>
                                        <input type="range" class="loan-slider" id="lTenureSlider" min="1" max="30"
                                            step="1" value="10" oninput="calcEMI()" />
                                        <div class="s-range-lbl"><span>1 Year</span><span>30 Years</span></div>
                                    </div>
                                </div>
                                <div class="emi-results">
                                    <div class="emi-big">
                                        <span class="emi-lbl">Monthly EMI</span>
                                        <span class="emi-num" id="emiResult">₹0</span>
                                    </div>
                                    <div class="breakdown">
                                        <div class="bk-item">
                                            <div class="bk-dot dp"></div>
                                            <div class="bk-info">
                                                <span class="bk-lbl">Principal</span>
                                                <span class="bk-val" id="bkPrincipal">₹0</span>
                                            </div>
                                        </div>
                                        <div class="bk-item">
                                            <div class="bk-dot di"></div>
                                            <div class="bk-info">
                                                <span class="bk-lbl">Total Interest</span>
                                                <span class="bk-val" id="bkInterest">₹0</span>
                                            </div>
                                        </div>
                                        <div class="bk-item total">
                                            <div class="bk-dot dt"></div>
                                            <div class="bk-info">
                                                <span class="bk-lbl">Total Payment</span>
                                                <span class="bk-val" id="bkTotal">₹0</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="visual-bar">
                                        <div class="vb-p" id="vbP" style="width:50%"></div>
                                        <div class="vb-i" id="vbI" style="width:50%"></div>
                                    </div>
                                    <div class="bar-leg">
                                        <span><span class="l-dot" style="background:#6366f1"></span>Principal</span>
                                        <span><span class="l-dot" style="background:#f59e0b"></span>Interest</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Contact CTA -->
                        <div class="loan-contact-cta fade-in-up">
                            <div class="cta-icon">🤝</div>
                            <h3>Ready to Apply for a Loan?</h3>
                            <p>Our loan specialists will find the best plan for you.</p>
                            <div class="cta-badge-loan">⏱️ Response within 24–48 hours</div>
                            <br>
                            <button class="btn-cta-loan" onclick="openModal()">
                                ✉️ &nbsp;Get in Touch
                            </button>
                        </div>
                    </div>

                    <!-- Contact Modal -->
                    <div class="modal-overlay" id="modalOverlay" onclick="handleOverlayClick(event)">
                        <div class="modal-box">
                            <div class="modal-top-bar"></div>
                            <div class="modal-body">
                                <button class="modal-close-btn" onclick="closeModal()">✕</button>
                                <div class="modal-header">
                                    <span class="modal-emoji">📧</span>
                                    <h2>Get Expert Assistance</h2>
                                    <p class="modal-subtitle">Interested in our Loan services</p>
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
                        var LOAN_RATES = { home: 8.5, business: 14.0, study: 10.5 };
                        var LOAN_NAMES = { home: 'Home Loan', business: 'Business Loan', study: 'Study Loan' };
                        var LOAN_MAX = { home: 50000000, business: 20000000, study: 5000000 };
                        var LOAN_TMAX = { home: 30, business: 15, study: 15 };
                        var currentLoan = 'home';

                        function fmt(n) { return '₹' + Math.round(n).toLocaleString('en-IN'); }
                        function setFill(el) {
                            var pct = ((el.value - el.min) / (el.max - el.min)) * 100;
                            el.style.setProperty('--fill', pct + '%');
                        }

                        function selectLoan(type) {
                            currentLoan = type;
                            Object.keys(LOAN_RATES).forEach(function (t) {
                                document.getElementById('ltype-' + t).classList.toggle('active', t === type);
                            });
                            document.getElementById('loanTypeLabel').textContent = LOAN_NAMES[type] + ' @ ' + LOAN_RATES[type].toFixed(2) + '% p.a.';
                            // Update slider maxes
                            var amtSlider = document.getElementById('lAmtSlider');
                            var tenSlider = document.getElementById('lTenureSlider');
                            amtSlider.max = LOAN_MAX[type];
                            tenSlider.max = LOAN_TMAX[type];
                            if (parseFloat(amtSlider.value) > LOAN_MAX[type]) amtSlider.value = LOAN_MAX[type];
                            if (parseInt(tenSlider.value) > LOAN_TMAX[type]) tenSlider.value = LOAN_TMAX[type];
                            calcEMI();
                            document.querySelector('.emi-calc-section').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                        }

                        function calcEMI() {
                            var P = parseFloat(document.getElementById('lAmtSlider').value);
                            var years = parseInt(document.getElementById('lTenureSlider').value);
                            var r = LOAN_RATES[currentLoan] / 12 / 100;
                            var n = years * 12;
                            var emi = r === 0 ? P / n : P * r * Math.pow(1 + r, n) / (Math.pow(1 + r, n) - 1);
                            var totalPay = emi * n;
                            var totalInt = totalPay - P;
                            var pPct = (P / totalPay) * 100;
                            var iPct = (totalInt / totalPay) * 100;

                            document.getElementById('lAmt').textContent = fmt(P);
                            document.getElementById('lTenure').textContent = years + (years === 1 ? ' Year' : ' Years');
                            document.getElementById('emiResult').textContent = fmt(emi);
                            document.getElementById('bkPrincipal').textContent = fmt(P);
                            document.getElementById('bkInterest').textContent = fmt(totalInt);
                            document.getElementById('bkTotal').textContent = fmt(totalPay);
                            document.getElementById('vbP').style.width = pPct.toFixed(1) + '%';
                            document.getElementById('vbI').style.width = iPct.toFixed(1) + '%';

                            setFill(document.getElementById('lAmtSlider'));
                            setFill(document.getElementById('lTenureSlider'));
                        }

                        window.addEventListener('DOMContentLoaded', function () {
                            selectLoan('home');
                            calcEMI();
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
                            formData.append('loanType', LOAN_NAMES[currentLoan]);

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