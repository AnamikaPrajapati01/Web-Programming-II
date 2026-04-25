<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In — SheWear</title>
    <meta name="description" content="Sign in to your SheWear account.">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Inter', sans-serif;
            background: #f8f4f0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .announcement-bar {
            background: #1a1a1a; color: #fff; text-align: center;
            padding: 8px; font-size: 0.75rem; letter-spacing: 1.5px;
        }
        .navbar { background: #fff; border-bottom: 1px solid #e8e0d8; padding: 16px 24px; }
        .navbar-brand {
            font-family: 'Playfair Display', serif; font-size: 1.6rem;
            font-weight: 600; color: #1a1a1a !important; text-decoration: none;
        }
        .page-wrapper {
            flex: 1; display: flex; align-items: center;
            justify-content: center; padding: 60px 16px;
        }
        .login-card {
            background: #fff; border-radius: 16px;
            box-shadow: 0 8px 40px rgba(0,0,0,0.08);
            width: 100%; max-width: 460px; overflow: hidden;
        }
        .card-header-band {
            background: linear-gradient(135deg, #1a1a1a 0%, #3a2a2a 100%);
            color: #fff; padding: 36px 40px 28px; text-align: center;
        }
        .card-header-band h1 {
            font-family: 'Playfair Display', serif; font-size: 1.8rem;
            font-weight: 600; margin-bottom: 6px;
        }
        .card-header-band p { font-size: 0.85rem; color: rgba(255,255,255,0.7); font-weight: 300; }
        .card-body-inner { padding: 36px 40px 40px; }
        .form-label {
            font-size: 0.8rem; font-weight: 500; color: #555;
            text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 6px;
        }
        .form-control {
            border: 1.5px solid #e0d8d0; border-radius: 8px;
            padding: 11px 14px; font-size: 0.9rem;
            transition: border-color 0.2s, box-shadow 0.2s; background: #fdfcfb;
        }
        .form-control:focus {
            border-color: #1a1a1a; box-shadow: 0 0 0 3px rgba(26,26,26,0.08); background: #fff;
        }
        .input-group-text {
            background: #fdfcfb; border: 1.5px solid #e0d8d0; border-right: none;
            border-radius: 8px 0 0 8px; color: #888;
        }
        .input-group .form-control { border-left: none; border-radius: 0 8px 8px 0; }
        .input-group .form-control:focus { border-left: none; }
        .password-toggle {
            border: 1.5px solid #e0d8d0; border-left: none;
            border-radius: 0 8px 8px 0; background: #fdfcfb;
            cursor: pointer; color: #888; transition: color 0.2s;
        }
        .password-toggle:hover { color: #1a1a1a; }
        .alert-error {
            background: #fff0f0; border: 1px solid #f5c6cb;
            border-left: 4px solid #dc3545; border-radius: 8px;
            padding: 12px 16px; font-size: 0.87rem; color: #842029;
            margin-bottom: 20px; display: flex; align-items: center; gap: 10px;
        }
        .btn-login {
            width: 100%; background: #1a1a1a; color: #fff; border: none;
            border-radius: 8px; padding: 13px; font-size: 0.9rem; font-weight: 500;
            letter-spacing: 0.8px; text-transform: uppercase; cursor: pointer;
            transition: background 0.25s, transform 0.15s; margin-top: 8px;
        }
        .btn-login:hover  { background: #333; transform: translateY(-1px); }
        .btn-login:active { transform: translateY(0); }
        .divider {
            display: flex; align-items: center; gap: 12px;
            margin: 20px 0; color: #bbb; font-size: 0.8rem;
        }
        .divider::before, .divider::after {
            content: ''; flex: 1; height: 1px; background: #e8e0d8;
        }
        .register-link { text-align: center; font-size: 0.87rem; color: #666; }
        .register-link a { color: #1a1a1a; font-weight: 600; text-decoration: none; }
        .register-link a:hover { text-decoration: underline; }
        footer {
            text-align: center; padding: 20px; font-size: 0.75rem;
            color: #aaa; border-top: 1px solid #eee; background: #fff;
        }
        @media (max-width: 540px) {
            .card-header-band { padding: 28px 24px 20px; }
            .card-body-inner  { padding: 28px 24px 32px; }
        }
    </style>
</head>
<body>

    <div class="announcement-bar">FREE STANDARD SHIPPING ON ORDERS OVER £100</div>

    <nav class="navbar">
        <div class="container d-flex align-items-center justify-content-between">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
            <a href="${pageContext.request.contextPath}/signup" class="btn btn-outline-dark btn-sm">Create Account</a>
        </div>
    </nav>

    <div class="page-wrapper">
        <div class="login-card">

            <div class="card-header-band">
                <h1>Welcome Back</h1>
                <p>Sign in to your SheWear account</p>
            </div>

            <div class="card-body-inner">

                <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert-error">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>${errorMessage}</span>
                </div>
                <% } %>

                <form id="loginForm"
                      action="${pageContext.request.contextPath}/login"
                      method="post" novalidate>

                    <!-- Email -->
                    <div class="mb-3">
                        <label class="form-label" for="email">Email Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                            <input type="email" class="form-control" id="email" name="email"
                                   placeholder="jane@example.com" required autocomplete="email">
                        </div>
                        <div class="invalid-feedback">Please enter a valid email address.</div>
                    </div>

                    <!-- Password -->
                    <div class="mb-4">
                        <label class="form-label" for="password">Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                            <input type="password" class="form-control" id="password" name="password"
                                   placeholder="Your password" required autocomplete="current-password">
                            <button type="button" class="btn password-toggle" id="togglePassword" tabindex="-1">
                                <i class="fa-regular fa-eye" id="eyeIcon"></i>
                            </button>
                        </div>
                        <div class="invalid-feedback">Password is required.</div>
                    </div>

                    <button type="submit" class="btn-login" id="submitBtn">
                        <i class="fa-solid fa-right-to-bracket me-2"></i>Sign In
                    </button>
                </form>

                <div class="divider">or</div>

                <div class="register-link">
                    Don't have an account?
                    <a href="${pageContext.request.contextPath}/signup">Create one free</a>
                </div>

            </div>
        </div>
    </div>

    <footer>&copy; 2024 SheWear.com — All rights reserved.</footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password toggle
        document.getElementById('togglePassword').addEventListener('click', () => {
            const p = document.getElementById('password');
            const i = document.getElementById('eyeIcon');
            const vis = p.type === 'text';
            p.type = vis ? 'password' : 'text';
            i.className = vis ? 'fa-regular fa-eye' : 'fa-regular fa-eye-slash';
        });
        // Bootstrap validation and API Login implementation
        const form = document.getElementById('loginForm');
        
        form.addEventListener('submit', async (e) => {
            e.preventDefault(); // Stop standard form submission
            console.log('Form submitted - checking validity...');
            
            if (!form.checkValidity()) { 
                e.stopPropagation(); 
                form.classList.add('was-validated');
                console.warn('Form validation failed!');
                return;
            }
            
            // Get form values
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            const btn = document.getElementById('submitBtn');
            const originalBtnHtml = btn.innerHTML;
            
            console.log('Form is valid - preparing API call...');
            console.log('Email:', email);
            console.log('API endpoint:', '${pageContext.request.contextPath}/api/auth/login');
            
            // UI Loading state
            btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-2"></i>Signing in...';
            btn.disabled = true;

            try {
                // Call the auth API
                const apiUrl = '${pageContext.request.contextPath}/api/auth/login';
                console.log('Sending fetch request to:', apiUrl);
                
                const response = await fetch(apiUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ email: email, password: password })
                });
                
                console.log('API Response Status:', response.status);

                const data = await response.json();
                console.log('API Response Data:', data);

                if (response.ok && data.status === 'success') {
                    // Success! Save JWT token to browser storage
                    console.log('Login successful, saving token...');
                    localStorage.setItem('shewear_token', data.token);
                    
                    // Show success on button temporarily
                    btn.innerHTML = '<i class="fa-solid fa-check me-2"></i>Success!';
                    btn.style.background = '#28a745';
                    
                    // Using traditional POST fallback to get UserSummary page populated for now
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/home';
                    }, 1000);
                } else {
                    // Handle API failure response
                    console.error('Login failed:', data.message);
                    showError(data.message || 'Invalid email or password.');
                    resetButton();
                }
            } catch (err) {
                console.error("Login API Error:", err);
                showError('Could not reach the server. Please try again later.');
                resetButton();
            }
            
            function resetButton() {
                btn.innerHTML = originalBtnHtml;
                btn.disabled = false;
            }
            
            function showError(msg) {
                // Remove existing alert if there is one
                const existingAlert = document.querySelector('.alert-error');
                if (existingAlert) existingAlert.remove();
                
                // Add new alert message
                const alertHtml = '<div class="alert-error"><i class="fa-solid fa-circle-exclamation"></i><span>' + msg + '</span></div>';
                document.querySelector('.card-body-inner').insertAdjacentHTML('afterbegin', alertHtml);
            }
        });
    </script>
</body>
</html>
