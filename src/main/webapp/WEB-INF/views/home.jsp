<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products — SheWear</title>
    <meta name="description" content="Discover SheWear's latest collection of women's fashion.">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Inter', sans-serif; background: #f8f4f0; min-height: 100vh; display: flex; flex-direction: column; }

        /* ── Announcement ── */
        .announcement-bar { background: #1a1a1a; color: #fff; text-align: center; padding: 8px; font-size: 0.75rem; letter-spacing: 1.5px; }

        /* ── Navbar ── */
        .navbar { background: #fff; border-bottom: 1px solid #e8e0d8; padding: 14px 32px; position: sticky; top: 0; z-index: 50; }
        .navbar-inner { display: flex; align-items: center; justify-content: space-between; max-width: 1400px; margin: 0 auto; width: 100%; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; font-weight: 600; color: #1a1a1a; text-decoration: none; }
        .nav-actions { display: flex; align-items: center; gap: 18px; }
        .nav-link-btn { font-size: 0.85rem; color: #555; text-decoration: none; font-weight: 500; transition: color 0.2s; }
        .nav-link-btn:hover { color: #1a1a1a; }
        .cart-badge { background: #1a1a1a; color: #fff; font-size: 0.68rem; padding: 2px 7px; border-radius: 12px; margin-left: 4px; font-weight: 700; }
        .welcome-msg { font-size: 0.88rem; color: #777; }
        .welcome-msg strong { color: #1a1a1a; }

        /* ── Page wrapper ── */
        .page-wrapper { flex: 1; padding: 40px 5%; max-width: 1400px; margin: 0 auto; width: 100%; }
        .page-title { font-family: 'Playfair Display', serif; font-size: 2.2rem; font-weight: 600; color: #1a1a1a; margin-bottom: 8px; text-align: center; }
        .page-subtitle { text-align: center; font-size: 0.9rem; color: #999; margin-bottom: 36px; }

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
        .product-desc { font-size: 0.83rem; color: #777; line-height: 1.55; margin-bottom: 16px; flex: 1; }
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

        footer { text-align: center; padding: 24px; font-size: 0.8rem; color: #888; border-top: 1px solid #e8e0d8; background: #fff; margin-top: auto; }
    </style>
</head>

<body>

    <div class="announcement-bar">FREE STANDARD SHIPPING ON ORDERS OVER £100</div>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-inner">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
            <div class="nav-actions">
                <c:if test="${user.role == 'ADMIN'}">
                    <a class="nav-link-btn" href="${pageContext.request.contextPath}/admin" id="adminPanelLink">
                        <i class="fa-solid fa-crown me-1"></i>Admin Panel
                    </a>
                </c:if>
                <a class="nav-link-btn" href="${pageContext.request.contextPath}/cart" id="cartNavLink">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span class="cart-badge" id="cartCount">
                        <%
                            java.util.List<?> sessionCart = (java.util.List<?>) session.getAttribute("shewear_cart");
                            out.print(sessionCart != null ? sessionCart.size() : 0);
                        %>
                    </span>
                </a>
                <span class="welcome-msg">Hi, <strong>${user.firstName}</strong></span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-dark btn-sm" id="signOutBtn">Sign Out</a>
            </div>
        </div>
    </nav>

    <!-- Page content -->
    <div class="page-wrapper">

        <h1 class="page-title">Discover Our Collection</h1>
        <p class="page-subtitle">Curated women's fashion, delivered to your door</p>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger mb-4">${errorMessage}</div>
        </c:if>

        <!-- Admin: Add Product Section -->
        <c:if test="${user.role == 'ADMIN'}">
            <div class="admin-section">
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
        <div class="product-grid" id="productGrid">
            <c:choose>
                <c:when test="${not empty products}">
                    <c:forEach var="product" items="${products}">
                        <div class="product-card">
                            <div class="product-img-wrapper">
                                <!-- Admin delete button -->
                                <c:if test="${user.role == 'ADMIN'}">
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
                            <c:if test="${user.role == 'ADMIN'}">Use the form above to add your first product!</c:if>
                            <c:if test="${user.role != 'ADMIN'}">Check back later for new arrivals!</c:if>
                        </p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

    </div>

    <footer>&copy; 2024 SheWear.com — All rights reserved.</footer>

    <!-- Toast container -->
    <div class="toast-wrap" id="toastWrap"></div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show a toast notification when "Add to Cart" is clicked.
        // The form still submits normally — the toast shows briefly before navigation.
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
