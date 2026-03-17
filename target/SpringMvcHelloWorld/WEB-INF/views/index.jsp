<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SheWear</title>
    <meta name="description"
        content="SheWear is a London fashion house producing contemporary, affordable luxury ladies clothing, dresses & more.">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background-color: #f0f2f5;
            color: #333;
        }
        .card {
            background: #fff;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 500px;
        }
        h1 {
            color: #2e7d32;
            margin-bottom: 10px;
        }
        p.greeting {
            font-size: 1.4rem;
            color: #555;
            margin: 20px 0;
        }
        .info {
            font-size: 0.9rem;
            color: #888;
            margin-top: 20px;
            line-height: 1.6;
        }
        a {
            color: #2e7d32;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Spring MVC Hello World</h1>

        <!-- Display the greeting from the Model -->
        <p class="greeting">${greeting}</p>

        <p class="info">
            Try: <a href="${pageContext.request.contextPath}/hello?name=Abiral">/hello?name=Abiral</a>
        </p>
    </div>
</body>
</html>

<body>
    

    <div class="announcement-bar">
        FREE STANDARD SHIPPING ON ORDERS OVER £100
    </div>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <a class="navbar-brand mx-auto" href="index.html">SheWear</a>

            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="#">New In</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button"
                            data-bs-toggle="dropdown">Clothing</a>
                        <ul class="dropdown-menu border-0 shadow-sm p-3">
                            <li><a class="dropdown-item" href="dresses.html">Dresses</a></li>
                            <li><a class="dropdown-item" href="tops.html">Tops</a></li>
                            <li><a class="dropdown-item" href="skirts.html">Skirts</a></li>
                            <li><a class="dropdown-item" href="trousers.html">Trousers</a></li>
                            <li><a class="dropdown-item" href="knitwear.html">Knitwear</a></li>
                        </ul>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="#">Dresses</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Best Sellers</a></li>
                    <li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>
                </ul>
            </div>

            <div class="nav-icons d-flex align-items-center">
                <a href="#" class="nav-link px-2"><i class="fa-solid fa-magnifying-glass"></i></a>
                <!-- User icon opens Register modal -->
                <a href="#" class="nav-link px-2" data-bs-toggle="modal" data-bs-target="#registerModal">
                    <i class="fa-regular fa-user"></i>
                </a>
                <a href="#" class="nav-link px-2 position-relative">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-dark"
                        style="font-size: 0.6rem;">0</span>
                </a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section"
        style="background-image: url('https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=2070&auto=format&fit=crop'); background-size: cover; background-position: center;">
        <div class="hero-overlay">
            <h1 class="hero-title">New Season Arrivals</h1>
            <p class="hero-subtitle">Discover effortless elegance with our latest collection of contemporary designs.
            </p>
            <a href="#" class="btn btn-luxury">Shop The Collection</a>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="container my-5 py-5">
        <div class="text-center mb-5">
            <h2 class="display-6">Shop by Category</h2>
            <p class="text-muted">Explore our curated collections</p>
        </div>
        <div class="row g-4">
            <!-- Dresses -->
            <a href="dresses.html" class="category-card col-12 col-lg-6" style="text-decoration: none; color: inherit;">
                <img src="https://images.unsplash.com/photo-1595777457583-95e059d581b8?q=80&w=1964&auto=format&fit=crop"
                    alt="Dresses">
                <div class="category-info-overlay">
                    <h2 class="category-title-centered">Dresses</h2>
                </div>
            </a>
            <!-- Skirts -->
            <a href="skirts.html" class="category-card col-12 col-lg-6" style="text-decoration: none; color: inherit;">
                <img src="https://images.unsplash.com/photo-1573638687899-e2758e4a373f?w=600&auto=format&fit=crop&q=60"
                    alt="Skirts">
                <div class="category-info-overlay">
                    <h2 class="category-title-centered">Skirts</h2>
                </div>
            </a>
            <!-- Tops -->
            <a href="tops.html" class="category-card col-12 col-md-6 col-lg-4"
                style="text-decoration: none; color: inherit;">
                <img src="https://images.unsplash.com/photo-1767687700430-d1b2997ae598?w=600&auto=format&fit=crop&q=60"
                    alt="Tops">
                <div class="category-info-overlay">
                    <h2 class="category-title-centered">Tops</h2>
                </div>
            </a>
            <!-- Trousers -->
            <a href="trousers.html" class="category-card col-12 col-md-6 col-lg-4"
                style="text-decoration: none; color: inherit;">
                <img src="https://images.unsplash.com/photo-1770918655041-5de83c95ccf9?w=600&auto=format&fit=crop&q=60"
                    alt="Trousers">
                <div class="category-info-overlay">
                    <h2 class="category-title-centered">Trousers</h2>
                </div>
            </a>
            <!-- Knitwear -->
            <a href="knitwear.html" class="category-card col-12 col-lg-4"
                style="text-decoration: none; color: inherit;">
                <img src="https://images.unsplash.com/photo-1687275159654-13e292177bfc?w=600&auto=format&fit=crop&q=60"
                    alt="Knitwear">
                <div class="category-info-overlay">
                    <h2 class="category-title-centered">Knitwear</h2>
                </div>
            </a>
        </div>
    </section>

    <section class="newsletter-section">
        <div class="container">
            <h2 class="newsletter-title">Join The World of SheWear</h2>
            <p class="mb-4">Subscribe for 15% off your first order and stay updated with our latest news.</p>
            <form class="newsletter-form">
                <input type="email" placeholder="Enter your email address" class="form-control" required>
                <button type="submit" class="btn btn-dark">Subscribe</button>
            </form>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-6 col-lg-3 mb-4">
                    <h4 class="footer-heading">Help &amp; Information</h4>
                    <ul class="footer-links">
                        <li><a href="#">FAQs</a></li>
                        <li><a href="#">Shipping</a></li>
                        <li><a href="#">Returns Policy</a></li>
                        <li><a href="#">How To Return</a></li>
                        <li><a href="#">Student Discount</a></li>
                    </ul>
                </div>
                <div class="col-12 col-md-6 col-lg-3 mb-4">
                    <h4 class="footer-heading">About</h4>
                    <ul class="footer-links">
                        <li><a href="#">Our Story</a></li>
                        <li><a href="#">As Seen In The Press</a></li>
                        <li><a href="#">Modern Slavery Policy</a></li>
                    </ul>
                </div>
                <div class="col-12 col-md-6 col-lg-3 mb-4">
                    <h4 class="footer-heading">Contact</h4>
                    <ul class="footer-links">
                        <li><a href="contact.html">Contact Us</a></li>
                        <li><a href="#">Press Enquiries</a></li>
                        <li><a href="mailto:care@shewear.com">care@shewear.com</a></li>
                    </ul>
                </div>
                <div class="col-12 col-md-6 col-lg-3 mb-4 text-center text-md-start">
                    <h4 class="footer-heading">Follow Us</h4>
                    <div class="social-links align-items-center">
                        <a href="#"><i class="fa-brands fa-instagram"></i></a>
                        <a href="#"><i class="fa-brands fa-facebook"></i></a>
                        <a href="#"><i class="fa-brands fa-pinterest"></i></a>
                    </div>
                    <div class="mt-4">
                        <i class="fa-brands fa-cc-visa fa-2x me-2"></i>
                        <i class="fa-brands fa-cc-mastercard fa-2x me-2"></i>
                        <i class="fa-brands fa-cc-amex fa-2x me-2"></i>
                        <i class="fa-brands fa-cc-paypal fa-2x"></i>
                    </div>
                </div>
            </div>
            <div class="copyright text-center">
                <p>Copyright &copy; 2024 SheWear.com. All rights reserved. | <a href="#">Terms &amp; Conditions</a> | <a
                        href="#">Privacy &amp; Cookies</a></p>
            </div>
        </div>
    </footer>

    <!-- Register Modal (Bootstrap only, no custom JS) -->
    <div class="modal fade" id="registerModal" tabindex="-1" aria-labelledby="registerModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius:0; border:none;">
                <div class="modal-header border-0 pb-0">
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body px-4 pb-4 pt-0">
                    <div style="text-align:center; margin-bottom:30px;">
                        <h2 style="font-family:'Playfair Display',serif; font-size:2rem; margin-bottom:8px;">Create
                            Account</h2>
                        <p style="color:#666; font-size:0.9rem;">Register for exclusive benefits and faster checkout.
                        </p>
                    </div>
                    <form action="#" method="POST">
                        <div class="mb-3">
                            <label for="mFullName" class="form-label-luxury">Full Name</label>
                            <input type="text" class="form-control form-luxury" id="mFullName" name="fullName"
                                placeholder=" " required minlength="3">
                        </div>
                        <div class="mb-3">
                            <label for="mEmail" class="form-label-luxury">Email Address</label>
                            <input type="email" class="form-control form-luxury" id="mEmail" name="email"
                                placeholder=" " required>
                        </div>
                        <div class="mb-3">
                            <label for="mPassword" class="form-label-luxury">Password</label>
                            <input type="password" class="form-control form-luxury" id="mPassword" name="password"
                                placeholder=" " required minlength="8">
                        </div>
                        <div class="mb-3">
                            <label for="mConfirmPassword" class="form-label-luxury">Confirm Password</label>
                            <input type="password" class="form-control form-luxury" id="mConfirmPassword"
                                name="confirmPassword" placeholder=" " required>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" id="mTerms" required>
                            <label class="form-check-label" for="mTerms" style="font-size:0.83rem;">
                                I agree to the <a href="#" class="text-dark">Terms &amp; Conditions</a> and
                                <a href="#" class="text-dark">Privacy Policy</a>
                            </label>
                        </div>
                        <button type="submit" class="btn btn-luxury" style="width:100%; margin-top:10px;">Register
                            Now</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="navigation.js"></script>
</body>

</html>