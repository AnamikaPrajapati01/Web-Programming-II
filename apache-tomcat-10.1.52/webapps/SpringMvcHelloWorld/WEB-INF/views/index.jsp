<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SheWear — Contemporary Women's Fashion</title>
    <meta name="description" content="SheWear is a London fashion house producing contemporary, affordable luxury ladies clothing, dresses and more.">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Inter', sans-serif; background: #fff; color: #1a1a1a; overflow-x: hidden; }

        /* ── Announcement bar ── */
        .announcement-bar {
            background: #1a1a1a; color: #fff; text-align: center;
            padding: 9px 16px; font-size: 0.75rem; letter-spacing: 1.8px;
            text-transform: uppercase;
        }

        /* ── Navbar ── */
        .site-nav {
            background: rgba(255,255,255,0.97); border-bottom: 1px solid #e8e0d8;
            padding: 16px 32px; display: flex; align-items: center;
            justify-content: space-between; position: sticky; top: 0; z-index: 100;
            backdrop-filter: blur(8px);
        }
        .nav-brand { font-family: 'Playfair Display', serif; font-size: 1.8rem; font-weight: 700; color: #1a1a1a; text-decoration: none; letter-spacing: -0.5px; }
        .nav-links { display: flex; align-items: center; gap: 8px; }
        .btn-nav-login { border: 1.5px solid #1a1a1a; background: transparent; color: #1a1a1a; border-radius: 8px; padding: 8px 22px; font-size: 0.85rem; font-weight: 600; text-decoration: none; letter-spacing: 0.5px; transition: all 0.22s; display: inline-flex; align-items: center;}
        .btn-nav-login:hover { background: #1a1a1a; color: #fff; }
        .btn-nav-signup { background: #1a1a1a; color: #fff; border: none; border-radius: 8px; padding: 9px 22px; font-size: 0.85rem; font-weight: 600; text-decoration: none; letter-spacing: 0.5px; transition: background 0.22s, transform 0.15s; }
        .btn-nav-signup:hover { background: #333; transform: translateY(-1px); color: #fff; }

        /* ── Hero ── */
        .hero {
            position: relative; min-height: 92vh; display: flex; align-items: center; justify-content: center;
            background: url('https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=2070&auto=format&fit=crop') center/cover no-repeat;
            overflow: hidden;
        }
        .hero::before { content: ''; position: absolute; inset: 0; background: linear-gradient(160deg, rgba(0,0,0,0.55) 0%, rgba(0,0,0,0.25) 60%, rgba(0,0,0,0.4) 100%); }
        .hero-content { position: relative; z-index: 2; text-align: center; padding: 0 24px; max-width: 700px; }
        .hero-eyebrow { display: inline-block; background: rgba(255,255,255,0.15); color: rgba(255,255,255,0.9); backdrop-filter: blur(6px); border: 1px solid rgba(255,255,255,0.2); border-radius: 20px; font-size: 0.72rem; letter-spacing: 2.5px; text-transform: uppercase; padding: 6px 18px; margin-bottom: 22px; }
        .hero-title { font-family: 'Playfair Display', serif; font-size: clamp(2.6rem, 6vw, 4.2rem); font-weight: 700; color: #fff; line-height: 1.15; margin-bottom: 18px; }
        .hero-title em { font-style: italic; color: #f5c6a0; }
        .hero-subtitle { font-size: 1.05rem; color: rgba(255,255,255,0.82); line-height: 1.7; margin-bottom: 36px; font-weight: 300; }
        .hero-actions { display: flex; gap: 14px; justify-content: center; flex-wrap: wrap; }
        .btn-hero-primary { background: #fff; color: #1a1a1a; border: none; border-radius: 10px; padding: 15px 36px; font-size: 0.92rem; font-weight: 700; text-decoration: none; letter-spacing: 0.8px; text-transform: uppercase; transition: all 0.22s; display: inline-flex; align-items: center; gap: 8px; }
        .btn-hero-primary:hover { background: #f0ebe5; transform: translateY(-2px); box-shadow: 0 8px 28px rgba(0,0,0,0.18); color: #1a1a1a; }
        .btn-hero-ghost { background: transparent; color: #fff; border: 2px solid rgba(255,255,255,0.6); border-radius: 10px; padding: 14px 32px; font-size: 0.92rem; font-weight: 600; text-decoration: none; letter-spacing: 0.8px; text-transform: uppercase; transition: all 0.22s; display: inline-flex; align-items: center; gap: 8px; }
        .btn-hero-ghost:hover { background: rgba(255,255,255,0.12); border-color: #fff; color: #fff; transform: translateY(-2px); }

        /* ── Trust strip ── */
        .trust-strip { background: #f8f4f0; border-top: 1px solid #ece5dc; border-bottom: 1px solid #ece5dc; padding: 18px 0; }
        .trust-items { display: flex; justify-content: center; flex-wrap: wrap; gap: 40px; }
        .trust-item { display: flex; align-items: center; gap: 10px; font-size: 0.82rem; color: #555; font-weight: 500; }
        .trust-item i { color: #1a1a1a; font-size: 1rem; }

        /* ── Section ── */
        .section { padding: 80px 5%; }
        .section-label { font-size: 0.72rem; letter-spacing: 3px; text-transform: uppercase; color: #bbb; margin-bottom: 10px; font-weight: 600; }
        .section-title { font-family: 'Playfair Display', serif; font-size: clamp(1.8rem, 3vw, 2.6rem); font-weight: 700; color: #1a1a1a; line-height: 1.2; margin-bottom: 12px; }
        .section-sub { font-size: 0.95rem; color: #888; line-height: 1.7; max-width: 520px; margin: 0 auto 44px; }

        /* ── Category grid ── */
        .cat-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; }
        .cat-card { position: relative; border-radius: 14px; overflow: hidden; aspect-ratio: 3/4; cursor: pointer; }
        .cat-card.tall { grid-row: span 2; aspect-ratio: auto; }
        .cat-card img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
        .cat-card:hover img { transform: scale(1.06); }
        .cat-overlay { position: absolute; inset: 0; background: linear-gradient(180deg, transparent 50%, rgba(0,0,0,0.7) 100%); display: flex; align-items: flex-end; padding: 22px 20px; }
        .cat-name { font-family: 'Playfair Display', serif; color: #fff; font-size: 1.4rem; font-weight: 600; }
        .cat-link { position: absolute; inset: 0; z-index: 2; }

        /* ── Feature strip ── */
        .feature-strip { background: #1a1a1a; padding: 70px 5%; display: grid; grid-template-columns: 1fr 1fr; gap: 60px; align-items: center; }
        .feature-strip-text { color: #fff; }
        .feature-strip-text .section-label { color: rgba(255,255,255,0.4); }
        .feature-strip-text .section-title { color: #fff; }
        .feature-strip-text p { color: rgba(255,255,255,0.7); font-size: 0.95rem; line-height: 1.8; margin-bottom: 28px; }
        .btn-feature { background: #fff; color: #1a1a1a; border: none; border-radius: 10px; padding: 13px 28px; font-size: 0.88rem; font-weight: 700; text-decoration: none; letter-spacing: 0.6px; text-transform: uppercase; transition: all 0.22s; display: inline-flex; align-items: center; gap: 8px; }
        .btn-feature:hover { background: #f0ebe5; transform: translateY(-1px); color: #1a1a1a; }
        .feature-img { border-radius: 14px; overflow: hidden; aspect-ratio: 4/5; }
        .feature-img img { width: 100%; height: 100%; object-fit: cover; }

        /* ── Login CTA panel ── */
        .login-cta { background: linear-gradient(135deg, #f8f4f0 0%, #ece5dc 100%); padding: 80px 5%; text-align: center; }
        .login-cta-card { background: #fff; border-radius: 20px; box-shadow: 0 12px 48px rgba(0,0,0,0.08); max-width: 560px; margin: 0 auto; padding: 52px 48px; }
        .login-cta-icon { width: 64px; height: 64px; background: #1a1a1a; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 22px; font-size: 1.4rem; color: #fff; }
        .login-cta h2 { font-family: 'Playfair Display', serif; font-size: 1.9rem; font-weight: 700; color: #1a1a1a; margin-bottom: 10px; }
        .login-cta p { font-size: 0.92rem; color: #888; line-height: 1.7; margin-bottom: 30px; }
        .login-cta-btns { display: flex; gap: 12px; justify-content: center; }
        .btn-cta-login { background: #1a1a1a; color: #fff; border: none; border-radius: 10px; padding: 13px 30px; font-size: 0.9rem; font-weight: 700; text-decoration: none; letter-spacing: 0.6px; transition: all 0.22s; }
        .btn-cta-login:hover { background: #333; transform: translateY(-1px); color: #fff; }
        .btn-cta-register { background: transparent; color: #1a1a1a; border: 1.5px solid #1a1a1a; border-radius: 10px; padding: 12px 28px; font-size: 0.9rem; font-weight: 600; text-decoration: none; letter-spacing: 0.6px; transition: all 0.22s; }
        .btn-cta-register:hover { background: #1a1a1a; color: #fff; transform: translateY(-1px); }

        /* ── Perks ── */
        .perks { padding: 70px 5%; background: #fff; }
        .perks-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 36px; max-width: 1100px; margin: 0 auto; }
        .perk-card { text-align: center; padding: 30px 20px; }
        .perk-icon { width: 56px; height: 56px; background: #f8f4f0; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; font-size: 1.2rem; color: #1a1a1a; }
        .perk-card h4 { font-family: 'Playfair Display', serif; font-size: 1.05rem; font-weight: 600; color: #1a1a1a; margin-bottom: 8px; }
        .perk-card p { font-size: 0.82rem; color: #999; line-height: 1.6; }

        /* ── Footer ── */
        footer { background: #1a1a1a; color: rgba(255,255,255,0.6); padding: 52px 5% 28px; }
        .footer-top { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 40px; margin-bottom: 48px; }
        .footer-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; font-weight: 700; color: #fff; margin-bottom: 14px; display: block; }
        .footer-tagline { font-size: 0.82rem; line-height: 1.7; color: rgba(255,255,255,0.5); }
        .footer-col h5 { color: #fff; font-size: 0.78rem; font-weight: 700; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 16px; }
        .footer-col ul { list-style: none; padding: 0; }
        .footer-col li { margin-bottom: 10px; }
        .footer-col a { color: rgba(255,255,255,0.5); text-decoration: none; font-size: 0.83rem; transition: color 0.2s; }
        .footer-col a:hover { color: #fff; }
        .footer-bottom { border-top: 1px solid rgba(255,255,255,0.1); padding-top: 24px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; }
        .footer-copy { font-size: 0.78rem; }
        .social-links { display: flex; gap: 14px; }
        .social-links a { color: rgba(255,255,255,0.5); font-size: 1rem; transition: color 0.2s; }
        .social-links a:hover { color: #fff; }

        @media (max-width: 900px) {
            .cat-grid { grid-template-columns: 1fr 1fr; }
            .cat-card.tall { grid-row: span 1; }
            .feature-strip { grid-template-columns: 1fr; }
            .footer-top { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 600px) {
            .cat-grid { grid-template-columns: 1fr; }
            .hero-actions { flex-direction: column; align-items: center; }
            .login-cta-btns { flex-direction: column; }
            .login-cta-card { padding: 36px 24px; }
            .footer-top { grid-template-columns: 1fr; }
            .trust-items { gap: 20px; }
        }

        /* ── Admin Section ── */
        .admin-section { background: #fff; border-radius: 14px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 28px 32px; margin-bottom: 40px; border: 1px solid #f0ebe5; }
        .admin-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
        .admin-header-title { display: flex; align-items: center; gap: 10px; font-size: 1.15rem; font-weight: 700; color: #1a1a1a; }
        .admin-header-title i { color: #c0392b; }
        .btn-admin-panel { background: #1a1a1a; color: #fff; border: none; border-radius: 8px; padding: 8px 18px; font-size: 0.8rem; font-weight: 600; letter-spacing: 0.8px; text-transform: uppercase; text-decoration: none; cursor: pointer; transition: background 0.2s; }
        .btn-admin-panel:hover { background: #333; color: #fff; }
        .product-form .form-label { font-size: 0.75rem; font-weight: 600; color: #666; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 5px; }
        .product-form .form-control { border: 1.5px solid #e0d8d0; border-radius: 8px; padding: 10px 14px; font-size: 0.88rem; background: #fdfcfb; transition: all 0.2s; }
        .product-form .form-control:focus { border-color: #1a1a1a; box-shadow: 0 0 0 3px rgba(26,26,26,0.08); background: #fff; }
        .btn-submit-product { background: #1a1a1a; color: #fff; border: none; border-radius: 8px; padding: 11px 28px; font-size: 0.85rem; font-weight: 600; letter-spacing: 0.8px; text-transform: uppercase; cursor: pointer; transition: background 0.25s, transform 0.15s; }
        .btn-submit-product:hover { background: #333; transform: translateY(-1px); }

        /* ── Product Grid ── */
        .product-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 30px; }
        .product-card { background: #fff; border-radius: 14px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.04); transition: transform 0.3s ease, box-shadow 0.3s ease; display: flex; flex-direction: column; }
        .product-card:hover { transform: translateY(-6px); box-shadow: 0 16px 36px rgba(0,0,0,0.1); }

        .product-img-wrapper { position: relative; width: 100%; padding-top: 125%; overflow: hidden; background: #f4f0ec; }
        .product-img { position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
        .product-card:hover .product-img { transform: scale(1.06); }

        .admin-badge { position: absolute; top: 10px; right: 10px; background: rgba(0,0,0,0.72); color: #fff; font-size: 0.68rem; padding: 4px 9px; border-radius: 5px; text-transform: uppercase; letter-spacing: 1px; z-index: 2; }
        .delete-form { position: absolute; top: 10px; left: 10px; z-index: 2; }
        .btn-delete-card { background: rgba(220,53,69,0.9); color: #fff; border: none; border-radius: 6px; padding: 5px 10px; font-size: 0.75rem; cursor: pointer; transition: background 0.2s; backdrop-filter: blur(2px); }
        .btn-delete-card:hover { background: #dc3545; }

        .product-info { padding: 20px; display: flex; flex-direction: column; flex: 1; }
        .product-name { font-family: 'Playfair Display', serif; font-size: 1.15rem; font-weight: 600; color: #1a1a1a; margin-bottom: 6px; }
        .product-desc { font-size: 0.83rem; color: #777; line-height: 1.55; margin-bottom: 16px; flex: 1; text-align: left; }
        .price-row { display: flex; align-items: center; justify-content: space-between; margin-top: auto; }
        .product-price { font-size: 1.1rem; font-weight: 700; color: #1a1a1a; }

        /* ── Add to cart button ── */
        .btn-cart { background: #1a1a1a; color: #fff; border: none; border-radius: 7px; padding: 9px 18px; font-size: 0.8rem; font-weight: 600; letter-spacing: 0.5px; text-transform: uppercase; cursor: pointer; transition: all 0.25s ease; display: flex; align-items: center; gap: 6px; }
        .btn-cart:hover { background: #333; transform: scale(1.04); }
        .btn-cart:active { transform: scale(0.98); }

        /* ── Toast notification ── */
        .toast-wrap { position: fixed; bottom: 30px; right: 30px; z-index: 9999; display: flex; flex-direction: column; gap: 10px; }
        .toast-item { background: #1a1a1a; color: #fff; padding: 14px 22px; border-radius: 10px; font-size: 0.87rem; font-weight: 500; box-shadow: 0 8px 24px rgba(0,0,0,0.2); display: flex; align-items: center; gap: 10px; animation: slideIn 0.3s ease; }
        @keyframes slideIn { from { transform: translateX(120%); opacity: 0; } to { transform: translateX(0); opacity: 1; } }
        @keyframes slideOut { from { opacity: 1; } to { opacity: 0; transform: translateX(120%); } }
        .toast-item.removing { animation: slideOut 0.3s ease forwards; }
        .toast-item i { color: #27ae60; font-size: 1rem; }

        /* ── Empty state ── */
        .empty-state { text-align: center; padding: 60px 20px; color: #aaa; grid-column: 1 / -1; }
        .empty-state i { font-size: 3.5rem; color: #ddd; margin-bottom: 16px; display: block; }
        .empty-state h3 { font-family: 'Playfair Display', serif; font-size: 1.3rem; color: #999; }
    </style>
</head>
<body>

    <div class="announcement-bar">Free Standard Shipping on Orders Over £100 &nbsp;|&nbsp; New Arrivals Every Week</div>

    <!-- Navbar -->
    <nav class="site-nav">
        <a class="nav-brand" href="${pageContext.request.contextPath}/home">SheWear</a>
        <div class="nav-links">
            <c:choose>
                <c:when test="${not empty user}">
                    <c:if test="${user.role == 'ADMIN'}">
                        <a class="btn-nav-login" href="${pageContext.request.contextPath}/admin" style="border:none;">
                            <i class="fa-solid fa-crown me-1"></i>Admin Panel
                        </a>
                    </c:if>
                    <a class="btn-nav-login" href="${pageContext.request.contextPath}/cart" style="border:none;">
                        <i class="fa-solid fa-bag-shopping"></i> Cart 
                        <span class="badge bg-dark rounded-pill ms-1">
                            <%
                                java.util.List<?> sessionCart = (java.util.List<?>) session.getAttribute("shewear_cart");
                                out.print(sessionCart != null ? sessionCart.size() : 0);
                            %>
                        </span>
                    </a>
                    <span style="font-size: 0.85rem; font-weight: 500; margin: 0 10px; display:flex; align-items:center;">Hi, <strong>&nbsp;${user.firstName}</strong></span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn-nav-signup">Sign Out</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn-nav-login" id="navLoginBtn">
                        <i class="fa-regular fa-user" style="margin-right:6px;"></i>Sign In
                    </a>
                    <a href="${pageContext.request.contextPath}/signup" class="btn-nav-signup" id="navSignupBtn">
                        Create Account
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero" id="heroSection">
        <div class="hero-content">
            <span class="hero-eyebrow">New Season 2024</span>
            <h1 class="hero-title">Effortless Elegance, <em>Elevated</em> Style</h1>
            <p class="hero-subtitle">Discover our curated collection of contemporary women's fashion — crafted for the modern woman who demands both style and comfort.</p>
            <div class="hero-actions">
                <a href="#collection" class="btn-hero-primary" id="heroShopBtn">
                    <i class="fa-solid fa-bag-shopping"></i> Shop The Collection
                </a>
                <c:if test="${empty user}">
                    <a href="${pageContext.request.contextPath}/signup" class="btn-hero-ghost" id="heroRegisterBtn">
                        <i class="fa-solid fa-user-plus"></i> Create Free Account
                    </a>
                </c:if>
            </div>
        </div>
    </section>

    <!-- Trust Strip -->
    <div class="trust-strip">
        <div class="trust-items">
            <div class="trust-item"><i class="fa-solid fa-truck"></i> Free UK Delivery over £100</div>
            <div class="trust-item"><i class="fa-solid fa-rotate-left"></i> Easy 30-Day Returns</div>
            <div class="trust-item"><i class="fa-solid fa-lock"></i> Secure Checkout</div>
            <div class="trust-item"><i class="fa-regular fa-star"></i> 10,000+ Happy Customers</div>
        </div>
    </div>

    <!-- Categories -->
    <section class="section" style="background:#fff; text-align:center;">
        <div class="section-label">Explore</div>
        <h2 class="section-title">Shop by Category</h2>
        <p class="section-sub">From everyday essentials to statement pieces — discover your next favourite look.</p>

        <div class="cat-grid" style="max-width:1100px; margin:0 auto;">
            <div class="cat-card tall">
                <img src="https://images.unsplash.com/photo-1595777457583-95e059d581b8?q=80&w=800&auto=format&fit=crop" alt="Dresses">
                <div class="cat-overlay"><span class="cat-name">Dresses</span></div>
                <a href="#collection" class="cat-link" aria-label="Shop Dresses"></a>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1573638687899-e2758e4a373f?w=600&auto=format&fit=crop&q=60" alt="Skirts">
                <div class="cat-overlay"><span class="cat-name">Skirts</span></div>
                <a href="#collection" class="cat-link" aria-label="Shop Skirts"></a>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1767687700430-d1b2997ae598?w=600&auto=format&fit=crop&q=60" alt="Tops">
                <div class="cat-overlay"><span class="cat-name">Tops</span></div>
                <a href="#collection" class="cat-link" aria-label="Shop Tops"></a>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1770918655041-5de83c95ccf9?w=600&auto=format&fit=crop&q=60" alt="Trousers">
                <div class="cat-overlay"><span class="cat-name">Trousers</span></div>
                <a href="#collection" class="cat-link" aria-label="Shop Trousers"></a>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1687275159654-13e292177bfc?w=600&auto=format&fit=crop&q=60" alt="Knitwear">
                <div class="cat-overlay"><span class="cat-name">Knitwear</span></div>
                <a href="#collection" class="cat-link" aria-label="Shop Knitwear"></a>
            </div>
        </div>
    </section>

    <!-- Product Collection -->
    <section class="section" id="collection" style="background:#f8f4f0; text-align:center;">
        <div class="section-label">Explore</div>
        <h2 class="section-title">The Collection</h2>
        <p class="section-sub">From everyday essentials to statement pieces — discover your next favourite look.</p>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger mb-4 mx-auto" style="max-width: 800px;">${errorMessage}</div>
        </c:if>

        <!-- Admin Add Product -->
        <c:if test="${not empty user and user.role == 'ADMIN'}">
            <div class="admin-section mx-auto" style="max-width: 1100px; text-align: left;">
                <div class="admin-header">
                    <div class="admin-header-title">
                        <i class="fa-solid fa-crown"></i>
                        Admin — Add New Product
                    </div>
                    <a class="btn-admin-panel" href="${pageContext.request.contextPath}/admin" id="goToDashboardBtn">
                        <i class="fa-solid fa-gauge me-1"></i>Full Dashboard
                    </a>
                </div>
                <form class="product-form row g-3" action="${pageContext.request.contextPath}/products/add" method="post" id="addProductForm">
                    <div class="col-md-4">
                        <label class="form-label" for="prod-name">Product Name</label>
                        <input type="text" class="form-control" id="prod-name" name="name" required placeholder="e.g. Silk Evening Dress">
                    </div>
                    <div class="col-md-2">
                        <label class="form-label" for="prod-price">Price (£)</label>
                        <input type="number" step="0.01" min="0.01" class="form-control" id="prod-price" name="price" required placeholder="99.99">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label" for="prod-imageUrl">Image URL</label>
                        <input type="url" class="form-control" id="prod-imageUrl" name="imageUrl" required placeholder="https://example.com/image.jpg">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn-submit-product w-100" id="submitProductBtn">
                            <i class="fa-solid fa-plus me-1"></i> Add
                        </button>
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="prod-desc">Description</label>
                        <textarea class="form-control" id="prod-desc" name="description" rows="2" required placeholder="Describe the product details and fit..."></textarea>
                    </div>
                </form>
            </div>
        </c:if>

        <!-- Product Grid -->
        <div class="product-grid mx-auto" id="productGrid" style="max-width: 1200px; text-align: left;">
            <c:choose>
                <c:when test="${not empty products}">
                    <c:forEach var="product" items="${products}">
                        <div class="product-card">
                            <div class="product-img-wrapper">
                                <!-- Admin delete button -->
                                <c:if test="${not empty user and user.role == 'ADMIN'}">
                                    <div class="admin-badge">ID: ${product.id}</div>
                                    <form class="delete-form" action="${pageContext.request.contextPath}/products/delete" method="post">
                                        <input type="hidden" name="id" value="${product.id}">
                                        <button type="submit" class="btn-delete-card"
                                                onclick="return confirm('Delete ${product.name}?')">
                                            <i class="fa-solid fa-trash"></i>
                                        </button>
                                    </form>
                                </c:if>
                                <img src="${product.imageUrl}" alt="${product.name}" class="product-img"
                                     onerror="this.src='https://images.unsplash.com/photo-1515347619362-e61026046e27?q=80&w=600&auto=format&fit=crop';">
                            </div>
                            <div class="product-info">
                                <h3 class="product-name">${product.name}</h3>
                                <p class="product-desc">${product.description}</p>
                                <div class="price-row">
                                    <span class="product-price">£${product.price}</span>
                                    <!-- Real Add-to-Cart form POST -->
                                    <form action="${pageContext.request.contextPath}/cart/add" method="post" style="display:inline;">
                                        <input type="hidden" name="productId" value="${product.id}">
                                        <button type="submit" class="btn-cart"
                                                id="addToCart-${product.id}"
                                                data-product-name="${product.name}"
                                                onclick="showToast('${product.name}'); return true;">
                                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="fa-solid fa-box-open"></i>
                        <h3>No products available yet.</h3>
                        <p style="margin-top:8px;">
                            <c:if test="${not empty user and user.role == 'ADMIN'}">Use the form above to add your first product!</c:if>
                            <c:if test="${empty user or user.role != 'ADMIN'}">Check back later for new arrivals!</c:if>
                        </p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Feature Strip -->
    <div class="feature-strip">
        <div class="feature-strip-text">
            <div class="section-label">Our Promise</div>
            <h2 class="section-title" style="margin-bottom:16px;">Fashion That Feels as Good as It Looks</h2>
            <p>We believe every woman deserves to feel confident and beautiful. That's why every piece in our collection is carefully designed, ethically sourced, and crafted to last.</p>
            <a href="#collection" class="btn-feature" id="featureShopBtn">
                <i class="fa-solid fa-bag-shopping"></i> Start Shopping
            </a>
        </div>
        <div class="feature-img">
            <img src="https://images.unsplash.com/photo-1515347619362-e61026046e27?q=80&w=800&auto=format&fit=crop" alt="SheWear fashion">
        </div>
    </div>

    <!-- Login CTA Panel (Only shown if logged out) -->
    <c:if test="${empty user}">
        <section class="login-cta" id="loginCtaSection">
            <div class="login-cta-card">
                <div class="login-cta-icon"><i class="fa-solid fa-bag-shopping"></i></div>
                <h2>Ready to Shop?</h2>
                <p>Sign in to your SheWear account to browse our full collection, add items to your cart, and enjoy exclusive member benefits.</p>
                <div class="login-cta-btns">
                    <a href="${pageContext.request.contextPath}/login" class="btn-cta-login" id="ctaLoginBtn">
                        <i class="fa-regular fa-user me-2"></i>Sign In
                    </a>
                    <a href="${pageContext.request.contextPath}/signup" class="btn-cta-register" id="ctaRegisterBtn">
                        Create Account
                    </a>
                </div>
            </div>
        </section>
    </c:if>

    <!-- Perks -->
    <section class="perks">
        <div style="text-align:center; margin-bottom:48px;">
            <div class="section-label">Why SheWear</div>
            <h2 class="section-title">Shopping Made Beautiful</h2>
        </div>
        <div class="perks-grid">
            <div class="perk-card">
                <div class="perk-icon"><i class="fa-solid fa-truck-fast"></i></div>
                <h4>Free UK Delivery</h4>
                <p>Free standard shipping on all orders over £100. Express options also available.</p>
            </div>
            <div class="perk-card">
                <div class="perk-icon"><i class="fa-solid fa-rotate-left"></i></div>
                <h4>Easy Returns</h4>
                <p>Not happy? Return any item within 30 days for a full refund — no questions asked.</p>
            </div>
            <div class="perk-card">
                <div class="perk-icon"><i class="fa-solid fa-lock"></i></div>
                <h4>Secure Payment</h4>
                <p>Shop with confidence. We accept all major cards and your data is always protected.</p>
            </div>
            <div class="perk-card">
                <div class="perk-icon"><i class="fa-solid fa-headset"></i></div>
                <h4>Expert Support</h4>
                <p>Our friendly team is here to help you find your perfect fit, 7 days a week.</p>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="footer-top">
            <div>
                <span class="footer-brand">SheWear</span>
                <p class="footer-tagline">Contemporary, affordable luxury women's fashion. Designed in London, loved worldwide.</p>
            </div>
            <div class="footer-col">
                <h5>Shop</h5>
                <ul>
                    <li><a href="#collection">New Arrivals</a></li>
                    <li><a href="#collection">Dresses</a></li>
                    <li><a href="#collection">Tops</a></li>
                    <li><a href="#collection">Sale</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h5>Help</h5>
                <ul>
                    <li><a href="#">FAQs</a></li>
                    <li><a href="#">Shipping</a></li>
                    <li><a href="#">Returns</a></li>
                    <li><a href="#">Contact Us</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h5>Account</h5>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/login">Sign In</a></li>
                    <li><a href="${pageContext.request.contextPath}/signup">Register</a></li>
                    <li><a href="${pageContext.request.contextPath}/cart">My Cart</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <span class="footer-copy">&copy; 2024 SheWear.com — All rights reserved.</span>
            <div class="social-links">
                <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
                <a href="#" aria-label="Facebook"><i class="fa-brands fa-facebook"></i></a>
                <a href="#" aria-label="Pinterest"><i class="fa-brands fa-pinterest"></i></a>
                <a href="#" aria-label="TikTok"><i class="fa-brands fa-tiktok"></i></a>
            </div>
        </div>
    </footer>

    <!-- Toast container -->
    <div class="toast-wrap" id="toastWrap"></div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show a toast notification when "Add to Cart" is clicked.
        function showToast(productName) {
            const wrap = document.getElementById('toastWrap');
            const toast = document.createElement('div');
            toast.className = 'toast-item';
            toast.innerHTML = '<i class="fa-solid fa-circle-check"></i> <span><strong>' + productName + '</strong> added to cart!</span>';
            wrap.appendChild(toast);
            // Auto remove after 2 s
            setTimeout(() => {
                toast.classList.add('removing');
                setTimeout(() => toast.remove(), 300);
            }, 2000);
        }
    </script>
</body>
</html>
