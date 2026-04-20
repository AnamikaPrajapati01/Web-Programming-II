<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Create Account — SheWear</title>
        <meta name="description"
            content="Create your SheWear account to enjoy exclusive deals, early access to new arrivals, and a seamless shopping experience.">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link
            href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500;600&display=swap"
            rel="stylesheet">
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: #f8f4f0;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* ── Announcement bar ── */
            .announcement-bar {
                background: #1a1a1a;
                color: #fff;
                text-align: center;
                padding: 8px;
                font-size: 0.75rem;
                letter-spacing: 1.5px;
            }

            /* ── Navbar ── */
            .navbar {
                background: #fff;
                border-bottom: 1px solid #e8e0d8;
                padding: 16px 24px;
            }

            .navbar-brand {
                font-family: 'Playfair Display', serif;
                font-size: 1.6rem;
                font-weight: 600;
                color: #1a1a1a !important;
                text-decoration: none;
            }

            /* ── Page layout ── */
            .page-wrapper {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 60px 16px;
            }

            /* ── Card ── */
            .signup-card {
                background: #fff;
                border-radius: 16px;
                box-shadow: 0 8px 40px rgba(0, 0, 0, 0.08);
                width: 100%;
                max-width: 520px;
                overflow: hidden;
            }

            .card-header-band {
                background: linear-gradient(135deg, #1a1a1a 0%, #3a2a2a 100%);
                color: #fff;
                padding: 36px 40px 28px;
                text-align: center;
            }

            .card-header-band h1 {
                font-family: 'Playfair Display', serif;
                font-size: 1.8rem;
                font-weight: 600;
                margin-bottom: 6px;
            }

            .card-header-band p {
                font-size: 0.85rem;
                color: rgba(255, 255, 255, 0.7);
                font-weight: 300;
            }

            .card-body-inner {
                padding: 36px 40px 40px;
            }

            /* ── Form elements ── */
            .form-label {
                font-size: 0.8rem;
                font-weight: 500;
                color: #555;
                text-transform: uppercase;
                letter-spacing: 0.8px;
                margin-bottom: 6px;
            }

            .form-control {
                border: 1.5px solid #e0d8d0;
                border-radius: 8px;
                padding: 11px 14px;
                font-size: 0.9rem;
                transition: border-color 0.2s, box-shadow 0.2s;
                background: #fdfcfb;
            }

            .form-control:focus {
                border-color: #1a1a1a;
                box-shadow: 0 0 0 3px rgba(26, 26, 26, 0.08);
                background: #fff;
            }

            .input-group-text {
                background: #fdfcfb;
                border: 1.5px solid #e0d8d0;
                border-right: none;
                border-radius: 8px 0 0 8px;
                color: #888;
            }

            .input-group .form-control {
                border-left: none;
                border-radius: 0 8px 8px 0;
            }

            .input-group .form-control:focus {
                border-left: none;
            }

            /* ── Password toggle ── */
            .password-toggle {
                border: 1.5px solid #e0d8d0;
                border-left: none;
                border-radius: 0 8px 8px 0;
                background: #fdfcfb;
                cursor: pointer;
                color: #888;
                transition: color 0.2s;
            }

            .password-toggle:hover {
                color: #1a1a1a;
            }

            /* ── Error alert ── */
            .alert-error {
                background: #fff0f0;
                border: 1px solid #f5c6cb;
                border-left: 4px solid #dc3545;
                border-radius: 8px;
                padding: 12px 16px;
                font-size: 0.87rem;
                color: #842029;
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            /* ── Submit button ── */
            .btn-signup {
                width: 100%;
                background: #1a1a1a;
                color: #fff;
                border: none;
                border-radius: 8px;
                padding: 13px;
                font-size: 0.9rem;
                font-weight: 500;
                letter-spacing: 0.8px;
                text-transform: uppercase;
                cursor: pointer;
                transition: background 0.25s, transform 0.15s;
                margin-top: 8px;
            }

            .btn-signup:hover {
                background: #333;
                transform: translateY(-1px);
            }

            .btn-signup:active {
                transform: translateY(0);
            }

            .divider {
                display: flex;
                align-items: center;
                gap: 12px;
                margin: 20px 0;
                color: #bbb;
                font-size: 0.8rem;
            }

            .divider::before,
            .divider::after {
                content: '';
                flex: 1;
                height: 1px;
                background: #e8e0d8;
            }

            .login-link {
                text-align: center;
                font-size: 0.87rem;
                color: #666;
            }

            .login-link a {
                color: #1a1a1a;
                font-weight: 600;
                text-decoration: none;
            }

            .login-link a:hover {
                text-decoration: underline;
            }

            /* ── Password strength ── */
            .strength-bar-wrap {
                height: 4px;
                background: #e0d8d0;
                border-radius: 4px;
                margin-top: 6px;
                overflow: hidden;
            }

            .strength-bar {
                height: 100%;
                border-radius: 4px;
                transition: width 0.3s, background 0.3s;
                width: 0;
            }

            .strength-label {
                font-size: 0.75rem;
                color: #888;
                margin-top: 4px;
            }

            /* ── Footer ── */
            footer {
                text-align: center;
                padding: 20px;
                font-size: 0.75rem;
                color: #aaa;
                border-top: 1px solid #eee;
                background: #fff;
            }

            /* ── Responsive ── */
            @media (max-width: 540px) {
                .card-header-band {
                    padding: 28px 24px 20px;
                }

                .card-body-inner {
                    padding: 28px 24px 32px;
                }
            }
        </style>
    </head>

    <body>

        <div class="announcement-bar">FREE STANDARD SHIPPING ON ORDERS OVER £100</div>

        <!-- Navbar -->
        <nav class="navbar">
            <div class="container d-flex align-items-center justify-content-between">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
                <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-dark btn-sm">Sign In</a>
            </div>
        </nav>

        <!-- Page content -->
        <div class="page-wrapper">
            <div class="signup-card">

                <!-- Header band -->
                <div class="card-header-band">
                    <h1>Create Account</h1>
                    <p>Join SheWear and enjoy exclusive member benefits</p>
                </div>

                <!-- Form body -->
                <div class="card-body-inner">

                    <!-- Error message -->
                    <% if (request.getAttribute("errorMessage") !=null) { %>
                        <div class="alert-error" id="error-box">
                            <i class="fa-solid fa-circle-exclamation"></i>
                            <span>${errorMessage}</span>
                        </div>
                        <% } %>

                            <form id="signupForm" action="${pageContext.request.contextPath}/signup" method="post"
                                novalidate>

                                <!-- First / Last name row -->
                                <div class="row g-3 mb-3">
                                    <div class="col-6">
                                        <label class="form-label" for="firstName">First Name <span
                                                class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="firstName" name="firstName"
                                            placeholder="Jane" required autocomplete="given-name"
                                            value="${param.firstName}">
                                        <div class="invalid-feedback">First name is required.</div>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label" for="lastName">Last Name <span
                                                class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="lastName" name="lastName"
                                            placeholder="Doe" required autocomplete="family-name"
                                            value="${param.lastName}">
                                        <div class="invalid-feedback">Last name is required.</div>
                                    </div>
                                </div>

                                <!-- Email -->
                                <div class="mb-3">
                                    <label class="form-label" for="email">Email Address <span
                                            class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                                        <input type="email" class="form-control" id="email" name="email"
                                            placeholder="jane@example.com" required autocomplete="email"
                                            value="${param.email}">
                                    </div>
                                    <div class="invalid-feedback">Please enter a valid email address.</div>
                                </div>

                                <!-- Password -->
                                <div class="mb-1">
                                    <label class="form-label" for="password">Password <span
                                            class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                                        <input type="password" class="form-control" id="password" name="password"
                                            placeholder="At least 6 characters" required minlength="6"
                                            autocomplete="new-password">
                                        <button type="button" class="btn password-toggle" id="togglePassword"
                                            tabindex="-1">
                                            <i class="fa-regular fa-eye" id="eyeIcon"></i>
                                        </button>
                                    </div>
                                    <!-- Strength indicator -->
                                    <div class="strength-bar-wrap">
                                        <div class="strength-bar" id="strengthBar"></div>
                                    </div>
                                    <div class="strength-label" id="strengthLabel"></div>
                                    <div class="invalid-feedback">Password must be at least 6 characters.</div>
                                </div>

                                <!-- Phone (optional) -->
                                <div class="mb-4 mt-3">
                                    <label class="form-label" for="phone">Phone Number <span
                                            class="text-muted">(optional)</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                                        <input type="tel" class="form-control" id="phone" name="phone"
                                            placeholder="10-digit number" pattern="\d{10}" maxlength="10"
                                            autocomplete="tel" value="${param.phone}">
                                    </div>
                                    <div class="invalid-feedback">Phone must be exactly 10 digits.</div>
                                </div>

                                <!-- Submit -->
                                <button type="submit" class="btn-signup" id="submitBtn">
                                    <i class="fa-solid fa-user-plus me-2"></i>Create My Account
                                </button>
                            </form>

                            <div class="divider">or</div>

                            <div class="login-link">
                                Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a>
                            </div>

                </div><!-- /.card-body-inner -->
            </div><!-- /.signup-card -->
        </div><!-- /.page-wrapper -->

        <footer>
            &copy; 2024 SheWear.com — All rights reserved.
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // ── Password visibility toggle ──
            const toggleBtn = document.getElementById('togglePassword');
            const pwdInput = document.getElementById('password');
            const eyeIcon = document.getElementById('eyeIcon');

            toggleBtn.addEventListener('click', () => {
                const visible = pwdInput.type === 'text';
                pwdInput.type = visible ? 'password' : 'text';
                eyeIcon.className = visible ? 'fa-regular fa-eye' : 'fa-regular fa-eye-slash';
            });

            // ── Password strength indicator ──
            const strengthBar = document.getElementById('strengthBar');
            const strengthLabel = document.getElementById('strengthLabel');

            pwdInput.addEventListener('input', () => {
                const val = pwdInput.value;
                let score = 0;
                if (val.length >= 6) score++;
                if (val.length >= 10) score++;
                if (/[A-Z]/.test(val)) score++;
                if (/[0-9]/.test(val)) score++;
                if (/[^A-Za-z0-9]/.test(val)) score++;

                const levels = [
                    { label: '', color: '', width: '0%' },
                    { label: 'Weak', color: '#e74c3c', width: '25%' },
                    { label: 'Fair', color: '#e67e22', width: '50%' },
                    { label: 'Good', color: '#f1c40f', width: '75%' },
                    { label: 'Strong', color: '#27ae60', width: '88%' },
                    { label: 'Very Strong', color: '#1abc9c', width: '100%' }
                ];
                const lvl = levels[Math.min(score, 5)];
                strengthBar.style.width = val.length ? lvl.width : '0%';
                strengthBar.style.background = lvl.color;
                strengthLabel.textContent = val.length ? lvl.label : '';
            });

            // ── Client-side validation with Bootstrap ──
            const form = document.getElementById('signupForm');
            form.addEventListener('submit', e => {
                if (!form.checkValidity()) {
                    e.preventDefault();
                    e.stopPropagation();
                }

                form.classList.add('was-validated');
            });
        </script>
    </body>

    </html>