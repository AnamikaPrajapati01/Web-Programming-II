<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Cart — SheWear</title>
    <meta name="description" content="Review your shopping cart on SheWear.">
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
        .navbar-inner { display: flex; align-items: center; justify-content: space-between; max-width: 1300px; margin: 0 auto; width: 100%; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; font-weight: 600; color: #1a1a1a; text-decoration: none; }
        .nav-actions { display: flex; align-items: center; gap: 16px; }
        .nav-link-btn { font-size: 0.85rem; color: #555; text-decoration: none; font-weight: 500; transition: color 0.2s; }
        .nav-link-btn:hover { color: #1a1a1a; }
        .cart-badge { background: #1a1a1a; color: #fff; font-size: 0.7rem; padding: 2px 7px; border-radius: 12px; margin-left: 4px; font-weight: 600; }

        /* ── Page ── */
        .page-wrapper { flex: 1; max-width: 1100px; margin: 0 auto; width: 100%; padding: 40px 24px; }
        .page-title { font-family: 'Playfair Display', serif; font-size: 2rem; font-weight: 600; color: #1a1a1a; margin-bottom: 8px; }
        .page-subtitle { font-size: 0.9rem; color: #888; margin-bottom: 36px; }

        /* ── Layout ── */
        .cart-layout { display: grid; grid-template-columns: 1fr 340px; gap: 32px; align-items: start; }

        /* ── Cart items card ── */
        .cart-items-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); overflow: hidden; }
        .cart-items-header { padding: 20px 28px; border-bottom: 1px solid #f0ebe5; font-size: 0.85rem; font-weight: 600; color: #555; text-transform: uppercase; letter-spacing: 1px; }

        .cart-item { display: grid; grid-template-columns: 90px 1fr auto; gap: 20px; align-items: center; padding: 24px 28px; border-bottom: 1px solid #f0ebe5; transition: background 0.2s; }
        .cart-item:last-child { border-bottom: none; }
        .cart-item:hover { background: #fdfcfb; }

        .item-img { width: 90px; height: 110px; object-fit: cover; border-radius: 8px; }
        .item-img-placeholder { width: 90px; height: 110px; border-radius: 8px; background: #f0ebe5; display: flex; align-items: center; justify-content: center; color: #ccc; font-size: 1.8rem; }

        .item-details { display: flex; flex-direction: column; gap: 6px; }
        .item-name { font-family: 'Playfair Display', serif; font-size: 1.05rem; font-weight: 600; color: #1a1a1a; }
        .item-price-unit { font-size: 0.85rem; color: #888; }

        .item-qty-row { display: flex; align-items: center; gap: 10px; margin-top: 10px; }
        .qty-label { font-size: 0.8rem; color: #888; }
        .qty-val { font-size: 0.9rem; font-weight: 600; color: #1a1a1a; background: #f4f0ec; border-radius: 6px; padding: 3px 12px; }

        .item-right { display: flex; flex-direction: column; align-items: flex-end; gap: 12px; }
        .item-subtotal { font-size: 1.05rem; font-weight: 600; color: #1a1a1a; }
        .btn-remove { background: none; border: 1px solid #e0d8d0; border-radius: 6px; color: #999; padding: 5px 10px; font-size: 0.8rem; cursor: pointer; transition: all 0.2s; display: flex; align-items: center; gap: 5px; }
        .btn-remove:hover { background: #fff0f0; border-color: #dc3545; color: #dc3545; }

        /* ── Empty cart ── */
        .empty-cart { padding: 60px 28px; text-align: center; }
        .empty-cart i { font-size: 3.5rem; color: #ddd; margin-bottom: 16px; display: block; }
        .empty-cart h3 { font-family: 'Playfair Display', serif; font-size: 1.4rem; color: #555; margin-bottom: 8px; }
        .empty-cart p { font-size: 0.88rem; color: #aaa; }

        /* ── Order summary card ── */
        .summary-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 28px; position: sticky; top: 90px; }
        .summary-title { font-family: 'Playfair Display', serif; font-size: 1.2rem; font-weight: 600; color: #1a1a1a; margin-bottom: 20px; }
        .summary-row { display: flex; justify-content: space-between; font-size: 0.9rem; color: #555; padding: 8px 0; border-bottom: 1px solid #f0ebe5; }
        .summary-row.total { font-size: 1.1rem; font-weight: 700; color: #1a1a1a; border-bottom: none; padding-top: 16px; margin-top: 4px; }
        .summary-row.total span:last-child { color: #1a1a1a; }

        .btn-checkout { width: 100%; background: #1a1a1a; color: #fff; border: none; border-radius: 10px; padding: 14px; font-size: 0.9rem; font-weight: 600; letter-spacing: 0.8px; text-transform: uppercase; cursor: pointer; transition: background 0.25s, transform 0.15s; margin-top: 20px; }
        .btn-checkout:hover { background: #333; transform: translateY(-1px); }
        .btn-continue { display: block; text-align: center; margin-top: 12px; font-size: 0.85rem; color: #1a1a1a; text-decoration: none; font-weight: 500; }
        .btn-continue:hover { text-decoration: underline; }

        .btn-clear { width: 100%; background: none; border: 1.5px solid #e0d8d0; border-radius: 10px; color: #999; padding: 10px; font-size: 0.82rem; font-weight: 500; cursor: pointer; transition: all 0.2s; margin-top: 10px; }
        .btn-clear:hover { border-color: #dc3545; color: #dc3545; background: #fff0f0; }

        footer { text-align: center; padding: 24px; font-size: 0.8rem; color: #888; border-top: 1px solid #e8e0d8; background: #fff; margin-top: auto; }

        @media (max-width: 768px) {
            .cart-layout { grid-template-columns: 1fr; }
            .summary-card { position: static; }
            .cart-item { grid-template-columns: 70px 1fr; }
            .item-right { grid-column: 1 / -1; flex-direction: row; justify-content: space-between; padding-top: 0; }
        }
    </style>
</head>
<body>

    <div class="announcement-bar">FREE STANDARD SHIPPING ON ORDERS OVER £100</div>

    <nav class="navbar">
        <div class="navbar-inner">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
            <div class="nav-actions">
                <a class="nav-link-btn" href="${pageContext.request.contextPath}/home">
                    <i class="fa-solid fa-store me-1"></i>Shop
                </a>
                <c:if test="${user.role == 'ADMIN'}">
                    <a class="nav-link-btn" href="${pageContext.request.contextPath}/admin">
                        <i class="fa-solid fa-crown me-1"></i>Admin
                    </a>
                </c:if>
                <a class="nav-link-btn" href="${pageContext.request.contextPath}/cart">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span class="cart-badge">${cartItems.size()}</span>
                </a>
                <span class="nav-link-btn" style="color:#888;">Hi, <strong>${user.firstName}</strong></span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-dark btn-sm">Sign Out</a>
            </div>
        </div>
    </nav>

    <div class="page-wrapper">
        <div class="page-title">Shopping Cart</div>
        <div class="page-subtitle">
            <c:choose>
                <c:when test="${empty cartItems}">Your cart is empty</c:when>
                <c:otherwise>${cartItems.size()} item(s) in your cart</c:otherwise>
            </c:choose>
        </div>

        <c:choose>
            <c:when test="${empty cartItems}">
                <!-- Empty state -->
                <div style="background:#fff; border-radius:16px; box-shadow:0 4px 20px rgba(0,0,0,0.05);">
                    <div class="empty-cart">
                        <i class="fa-solid fa-cart-shopping"></i>
                        <h3>Your cart is empty</h3>
                        <p>Looks like you haven't added anything yet. Discover our collection!</p>
                        <a href="${pageContext.request.contextPath}/home"
                           class="btn btn-dark mt-4" style="border-radius:8px; padding:11px 28px; font-size:0.88rem; letter-spacing:0.8px; text-transform:uppercase;">
                            <i class="fa-solid fa-store me-2"></i>Browse Products
                        </a>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cart-layout">
                    <!-- Left: item list -->
                    <div class="cart-items-card">
                        <div class="cart-items-header">Your Items</div>

                        <c:forEach var="item" items="${cartItems}">
                            <div class="cart-item">
                                <!-- Image -->
                                <c:choose>
                                    <c:when test="${not empty item.imageUrl}">
                                        <img class="item-img"
                                             src="${item.imageUrl}" alt="${item.name}"
                                             onerror="this.src='https://images.unsplash.com/photo-1515347619362-e61026046e27?q=80&w=300&auto=format&fit=crop';">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="item-img-placeholder"><i class="fa-regular fa-image"></i></div>
                                    </c:otherwise>
                                </c:choose>

                                <!-- Details -->
                                <div class="item-details">
                                    <div class="item-name">${item.name}</div>
                                    <div class="item-price-unit">£<fmt:formatNumber value="${item.price}" pattern="#,##0.00"/> per item</div>
                                    <div class="item-qty-row">
                                        <span class="qty-label">Qty:</span>
                                        <span class="qty-val">${item.quantity}</span>
                                    </div>
                                </div>

                                <!-- Right: subtotal + remove -->
                                <div class="item-right">
                                    <div class="item-subtotal">£<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></div>
                                    <form action="${pageContext.request.contextPath}/cart/remove" method="post">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <button type="submit" class="btn-remove"
                                                onclick="return confirm('Remove ${item.name} from cart?')">
                                            <i class="fa-regular fa-trash-can"></i> Remove
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Right: order summary -->
                    <div class="summary-card">
                        <div class="summary-title">Order Summary</div>

                        <c:forEach var="item" items="${cartItems}">
                            <div class="summary-row">
                                <span>${item.name} × ${item.quantity}</span>
                                <span>£<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></span>
                            </div>
                        </c:forEach>

                        <div class="summary-row">
                            <span>Shipping</span>
                            <c:choose>
                                <c:when test="${cartTotal >= 100}"><span style="color:#27ae60;">Free</span></c:when>
                                <c:otherwise><span>£5.99</span></c:otherwise>
                            </c:choose>
                        </div>

                        <div class="summary-row total">
                            <span>Total</span>
                            <c:choose>
                                <c:when test="${cartTotal >= 100}">
                                    <span>£<fmt:formatNumber value="${cartTotal}" pattern="#,##0.00"/></span>
                                </c:when>
                                <c:otherwise>
                                    <span>£<fmt:formatNumber value="${cartTotal + 5.99}" pattern="#,##0.00"/></span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <button class="btn-checkout" onclick="alert('Checkout coming soon! Thank you for shopping with SheWear.')">
                            <i class="fa-solid fa-lock me-2"></i>Proceed to Checkout
                        </button>

                        <a href="${pageContext.request.contextPath}/home" class="btn-continue">
                            <i class="fa-solid fa-arrow-left me-1"></i>Continue Shopping
                        </a>

                        <form action="${pageContext.request.contextPath}/cart/clear" method="post">
                            <button type="submit" class="btn-clear"
                                    onclick="return confirm('Clear your entire cart?')">
                                <i class="fa-regular fa-trash-can me-1"></i>Clear Cart
                            </button>
                        </form>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <footer>&copy; 2024 SheWear.com — All rights reserved.</footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
