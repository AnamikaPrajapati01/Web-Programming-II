<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products — SheWear</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Inter', sans-serif; background: #f8f4f0; min-height: 100vh; display: flex; flex-direction: column; }
        .announcement-bar { background: #1a1a1a; color: #fff; text-align: center; padding: 8px; font-size: 0.75rem; letter-spacing: 1.5px; }
        .navbar { background: #fff; border-bottom: 1px solid #e8e0d8; padding: 16px 24px; position: sticky; top: 0; z-index: 10; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; font-weight: 600; color: #1a1a1a !important; text-decoration: none; }
        .header-content { display: flex; align-items: center; gap: 20px; }
        .welcome-msg { font-size: 0.9rem; color: #555; }
        .welcome-msg strong { color: #1a1a1a; }
        
        .page-wrapper { flex: 1; padding: 40px 5%; max-width: 1400px; margin: 0 auto; width: 100%; }
        .page-title { font-family: 'Playfair Display', serif; font-size: 2.2rem; font-weight: 600; color: #1a1a1a; margin-bottom: 30px; text-align: center; }
        
        /* ── Admin Form Section ── */
        .admin-section { background: #fff; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05); padding: 30px; margin-bottom: 40px; border: 1px solid #eee; }
        .admin-header { display: flex; align-items: center; gap: 10px; margin-bottom: 20px; font-size: 1.25rem; font-weight: 600; color: #1a1a1a; }
        .admin-header i { color: #d35400; }
        .product-form .form-label { font-size: 0.8rem; font-weight: 500; color: #555; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 6px; }
        .product-form .form-control { border: 1.5px solid #e0d8d0; border-radius: 8px; padding: 10px 14px; font-size: 0.9rem; background: #fdfcfb; transition: all 0.2s; }
        .product-form .form-control:focus { border-color: #1a1a1a; box-shadow: 0 0 0 3px rgba(26, 26, 26, 0.08); background: #fff; }
        .btn-submit-product { background: #1a1a1a; color: #fff; border: none; border-radius: 8px; padding: 12px 24px; font-size: 0.9rem; font-weight: 500; letter-spacing: 0.8px; text-transform: uppercase; cursor: pointer; transition: background 0.25s, transform 0.15s; width: 100%; margin-top: 10px; }
        .btn-submit-product:hover { background: #333; transform: translateY(-1px); }
        
        /* ── Product Grid ── */
        .product-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 30px; }
        .product-card { background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04); transition: transform 0.3s ease, box-shadow 0.3s ease; display: flex; flex-direction: column; }
        .product-card:hover { transform: translateY(-5px); box-shadow: 0 12px 30px rgba(0, 0, 0, 0.1); }
        .product-img-wrapper { position: relative; width: 100%; padding-top: 125%; /* 4:5 aspect ratio */ overflow: hidden; background: #f4f0ec; }
        .product-img { position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
        .product-card:hover .product-img { transform: scale(1.05); }
        .product-info { padding: 20px; display: flex; flex-direction: column; flex: 1; }
        .product-name { font-family: 'Playfair Display', serif; font-size: 1.25rem; font-weight: 600; color: #1a1a1a; margin-bottom: 8px; }
        .product-desc { font-size: 0.85rem; color: #666; line-height: 1.5; margin-bottom: 15px; flex: 1; }
        .price-row { display: flex; align-items: center; justify-content: space-between; margin-top: auto; }
        .product-price { font-size: 1.1rem; font-weight: 600; color: #1a1a1a; }
        .btn-cart { background: #fff; color: #1a1a1a; border: 1.5px solid #1a1a1a; border-radius: 6px; padding: 8px 16px; font-size: 0.8rem; font-weight: 500; letter-spacing: 0.5px; text-transform: uppercase; cursor: pointer; transition: all 0.2s ease; }
        .btn-cart:hover { background: #1a1a1a; color: #fff; }
        .admin-badge { position: absolute; top: 10px; right: 10px; background: rgba(0,0,0,0.7); color: #fff; font-size: 0.7rem; padding: 4px 8px; border-radius: 4px; text-transform: uppercase; letter-spacing: 1px; z-index: 2; }
        
        .empty-state { text-align: center; padding: 60px 20px; color: #888; grid-column: 1 / -1; }
        .empty-state i { font-size: 3rem; color: #ddd; margin-bottom: 15px; }

        footer { text-align: center; padding: 24px; font-size: 0.8rem; color: #888; border-top: 1px solid #e8e0d8; background: #fff; margin-top: auto; }
    </style>
</head>

<body>

    <div class="announcement-bar">FREE STANDARD SHIPPING ON ORDERS OVER £100</div>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="container-fluid px-4 d-flex align-items-center justify-content-between">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
            <div class="header-content">
                <span class="welcome-msg">Welcome back, <strong>${user.firstName}</strong></span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-dark btn-sm">Sign Out</a>
            </div>
        </div>
    </nav>

    <!-- Page content -->
    <div class="page-wrapper">
        
        <h1 class="page-title">Discover Our Collection</h1>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">${errorMessage}</div>
        </c:if>

        <c:if test="${user.role == 'ADMIN'}">
            <!-- Admin Section: Add Product Form -->
            <div class="admin-section">
                <div class="admin-header">
                    <i class="fa-solid fa-crown"></i> Admin Control: Add New Product
                </div>
                <form class="product-form row g-3" action="${pageContext.request.contextPath}/products/add" method="post">
                    <div class="col-md-6">
                        <label class="form-label" for="name">Product Name</label>
                        <input type="text" class="form-control" id="name" name="name" required placeholder="e.g. Silk Evening Dress">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label" for="price">Price (£)</label>
                        <input type="number" step="0.01" min="0.01" class="form-control" id="price" name="price" required placeholder="99.99">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label" for="imageUrl">Image URL</label>
                        <input type="url" class="form-control" id="imageUrl" name="imageUrl" required placeholder="https://example.com/image.jpg">
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="description">Description</label>
                        <textarea class="form-control" id="description" name="description" rows="2" required placeholder="Describe the product details and fit..."></textarea>
                    </div>
                    <div class="col-12 text-end">
                        <button type="submit" class="btn-submit-product" style="width: auto;">
                            <i class="fa-solid fa-plus me-2"></i> Add Product
                        </button>
                    </div>
                </form>
            </div>
        </c:if>

        <!-- Product Grid -->
        <div class="product-grid">
            <c:choose>
                <c:when test="${not empty products}">
                    <c:forEach var="product" items="${products}">
                        <div class="product-card">
                            <div class="product-img-wrapper">
                                <c:if test="${user.role == 'ADMIN'}">
                                    <div class="admin-badge">ID: ${product.id}</div>
                                    <form action="${pageContext.request.contextPath}/products/delete" method="post" style="position: absolute; top: 10px; left: 10px; z-index: 2;">
                                        <input type="hidden" name="id" value="${product.id}">
                                        <button type="submit" class="btn btn-sm btn-danger py-0 px-2" style="font-size: 0.75rem;" onclick="return confirm('Are you sure you want to delete this product?');"><i class="fa-solid fa-trash"></i></button>
                                    </form>
                                </c:if>
                                <img src="${product.imageUrl}" alt="${product.name}" class="product-img" onerror="this.src='https://images.unsplash.com/photo-1515347619362-e61026046e27?q=80&w=600&auto=format&fit=crop';">
                            </div>
                            <div class="product-info">
                                <h3 class="product-name">${product.name}</h3>
                                <p class="product-desc">${product.description}</p>
                                <div class="price-row">
                                    <span class="product-price">£${product.price}</span>
                                    <button class="btn-cart">
                                        <i class="fa-solid fa-cart-plus me-1"></i> Add
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="fa-solid fa-box-open"></i>
                        <h3>No products available yet.</h3>
                        <p>Check back later for new arrivals!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

    </div>

    <footer>
        &copy; 2024 SheWear.com — All rights reserved.
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Optional: Alert when Add to Cart is clicked
        document.querySelectorAll('.btn-cart').forEach(btn => {
            btn.addEventListener('click', function(e) {
                e.preventDefault();
                alert('Item added to cart! (Demo)');
            });
        });
    </script>
</body>
</html>
