<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard — SheWear</title>
    <meta name="description" content="SheWear Admin Panel — manage users and products.">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Inter', sans-serif; background: #f0ede8; min-height: 100vh; display: flex; flex-direction: column; }

        /* ── Announcement ── */
        .announcement-bar { background: #1a1a1a; color: #fff; text-align: center; padding: 8px; font-size: 0.75rem; letter-spacing: 1.5px; }

        /* ── Navbar ── */
        .navbar { background: linear-gradient(135deg, #1a1a1a 0%, #2d1f1f 100%); border-bottom: 1px solid #333; padding: 14px 32px; position: sticky; top: 0; z-index: 50; }
        .navbar-inner { display: flex; align-items: center; justify-content: space-between; max-width: 1400px; margin: 0 auto; width: 100%; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.6rem; font-weight: 600; color: #fff !important; text-decoration: none; }
        .admin-badge-tag { background: #c0392b; color: #fff; font-size: 0.65rem; padding: 2px 8px; border-radius: 10px; font-weight: 700; letter-spacing: 1.5px; text-transform: uppercase; margin-left: 10px; vertical-align: middle; }
        .nav-actions { display: flex; align-items: center; gap: 16px; }
        .nav-link-btn { font-size: 0.85rem; color: rgba(255,255,255,0.7); text-decoration: none; font-weight: 500; transition: color 0.2s; }
        .nav-link-btn:hover { color: #fff; }

        /* ── Page ── */
        .page-wrapper { flex: 1; max-width: 1400px; margin: 0 auto; width: 100%; padding: 40px 24px; }

        /* ── Stat cards ── */
        .stats-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 36px; }
        .stat-card { background: #fff; border-radius: 14px; padding: 24px 28px; box-shadow: 0 4px 16px rgba(0,0,0,0.05); display: flex; align-items: center; gap: 18px; }
        .stat-icon { width: 52px; height: 52px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.4rem; flex-shrink: 0; }
        .stat-icon.users-icon  { background: #fef3e2; color: #e67e22; }
        .stat-icon.prods-icon  { background: #eaf5fb; color: #2980b9; }
        .stat-icon.admin-icon  { background: #fdedec; color: #c0392b; }
        .stat-label { font-size: 0.75rem; color: #999; text-transform: uppercase; letter-spacing: 1px; font-weight: 600; margin-bottom: 4px; }
        .stat-value { font-size: 2rem; font-weight: 700; color: #1a1a1a; line-height: 1; }

        /* ── Section headers ── */
        .section-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
        .section-title { font-family: 'Playfair Display', serif; font-size: 1.4rem; font-weight: 600; color: #1a1a1a; display: flex; align-items: center; gap: 10px; }
        .section-title i { color: #c0392b; }

        /* ── Cards ── */
        .data-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); overflow: hidden; margin-bottom: 40px; }

        /* ── Table ── */
        .data-table { width: 100%; border-collapse: collapse; }
        .data-table thead tr { background: #f8f4f0; }
        .data-table th { padding: 14px 20px; font-size: 0.75rem; font-weight: 700; color: #888; text-transform: uppercase; letter-spacing: 1px; text-align: left; border-bottom: 1px solid #f0ebe5; }
        .data-table td { padding: 16px 20px; font-size: 0.88rem; color: #333; border-bottom: 1px solid #f8f4f0; vertical-align: middle; }
        .data-table tbody tr:last-child td { border-bottom: none; }
        .data-table tbody tr:hover { background: #fdfcfb; }

        /* ── Role badges ── */
        .role-badge { display: inline-block; font-size: 0.7rem; font-weight: 700; padding: 3px 10px; border-radius: 12px; letter-spacing: 1px; text-transform: uppercase; }
        .role-badge.admin { background: #fdedec; color: #c0392b; }
        .role-badge.user  { background: #eaf5fb; color: #2980b9; }

        /* ── Action buttons ── */
        .btn-del { background: none; border: 1px solid #e0d8d0; border-radius: 6px; color: #bbb; padding: 5px 11px; font-size: 0.78rem; cursor: pointer; transition: all 0.2s; }
        .btn-del:hover { background: #fff0f0; border-color: #dc3545; color: #dc3545; }

        /* ── Product thumbnails ── */
        .prod-thumb { width: 48px; height: 58px; object-fit: cover; border-radius: 6px; }

        /* ── Add product mini-form (inline in admin panel) ── */
        .add-form-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 28px; margin-bottom: 40px; }
        .form-label { font-size: 0.78rem; font-weight: 600; color: #666; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 5px; }
        .form-control { border: 1.5px solid #e0d8d0; border-radius: 8px; padding: 10px 14px; font-size: 0.88rem; background: #fdfcfb; transition: all 0.2s; }
        .form-control:focus { border-color: #1a1a1a; box-shadow: 0 0 0 3px rgba(26,26,26,0.08); background: #fff; }
        .btn-add-product { background: #1a1a1a; color: #fff; border: none; border-radius: 8px; padding: 11px 24px; font-size: 0.85rem; font-weight: 600; letter-spacing: 0.8px; text-transform: uppercase; cursor: pointer; transition: background 0.25s, transform 0.15s; }
        .btn-add-product:hover { background: #333; transform: translateY(-1px); }

        /* ── Empty state ── */
        .empty-row td { text-align: center; padding: 40px; color: #aaa; font-size: 0.88rem; }

        footer { text-align: center; padding: 24px; font-size: 0.8rem; color: #888; border-top: 1px solid #e8e0d8; background: #fff; margin-top: auto; }
    </style>
</head>
<body>

    <div class="announcement-bar">⚙ ADMIN MODE — SheWear Control Panel</div>

    <nav class="navbar">
        <div class="navbar-inner">
            <div style="display:flex; align-items:center;">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/">SheWear</a>
                <span class="admin-badge-tag">Admin</span>
            </div>
            <div class="nav-actions">
                <a class="nav-link-btn" href="${pageContext.request.contextPath}/home">
                    <i class="fa-solid fa-store me-1"></i>View Shop
                </a>
                <a class="nav-link-btn" href="${pageContext.request.contextPath}/cart">
                    <i class="fa-solid fa-bag-shopping me-1"></i>Cart
                </a>
                <span style="color:rgba(255,255,255,0.5); font-size:0.85rem;">Hi, <strong style="color:#fff;">${admin.firstName}</strong></span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Sign Out</a>
            </div>
        </div>
    </nav>

    <div class="page-wrapper">

        <!-- ── Stat cards ── -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon users-icon"><i class="fa-solid fa-users"></i></div>
                <div>
                    <div class="stat-label">Total Users</div>
                    <div class="stat-value">${users.size()}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon prods-icon"><i class="fa-solid fa-box-open"></i></div>
                <div>
                    <div class="stat-label">Total Products</div>
                    <div class="stat-value">${products.size()}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon admin-icon"><i class="fa-solid fa-crown"></i></div>
                <div>
                    <div class="stat-label">Admin Role</div>
                    <div class="stat-value" style="font-size:1.1rem; line-height:1.6;">${admin.email}</div>
                </div>
            </div>
        </div>

        <!-- ── Add Product Form ── -->
        <div class="add-form-card">
            <div class="section-header" style="margin-bottom:20px;">
                <div class="section-title"><i class="fa-solid fa-circle-plus"></i> Add New Product</div>
            </div>
            <form class="row g-3" action="${pageContext.request.contextPath}/products/add" method="post">
                <div class="col-md-4">
                    <label class="form-label" for="admin-name">Product Name</label>
                    <input type="text" class="form-control" id="admin-name" name="name" required placeholder="e.g. Silk Evening Dress">
                </div>
                <div class="col-md-2">
                    <label class="form-label" for="admin-price">Price (£)</label>
                    <input type="number" step="0.01" min="0.01" class="form-control" id="admin-price" name="price" required placeholder="99.99">
                </div>
                <div class="col-md-4">
                    <label class="form-label" for="admin-imageUrl">Image URL</label>
                    <input type="url" class="form-control" id="admin-imageUrl" name="imageUrl" required placeholder="https://example.com/image.jpg">
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn-add-product w-100"><i class="fa-solid fa-plus me-1"></i> Add</button>
                </div>
                <div class="col-12">
                    <label class="form-label" for="admin-desc">Description</label>
                    <textarea class="form-control" id="admin-desc" name="description" rows="2" required placeholder="Describe the product..."></textarea>
                </div>
            </form>
        </div>

        <!-- ── Products Table ── -->
        <div class="section-header">
            <div class="section-title"><i class="fa-solid fa-box-open"></i> Products</div>
        </div>
        <div class="data-card">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Image</th>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Price</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty products}">
                            <c:forEach var="product" items="${products}">
                                <tr>
                                    <td style="color:#aaa; font-size:0.8rem;">#${product.id}</td>
                                    <td>
                                        <img class="prod-thumb"
                                             src="${product.imageUrl}" alt="${product.name}"
                                             onerror="this.src='https://images.unsplash.com/photo-1515347619362-e61026046e27?q=80&w=100&auto=format&fit=crop';">
                                    </td>
                                    <td><strong>${product.name}</strong></td>
                                    <td style="max-width:260px; color:#777;">${product.description}</td>
                                    <td><strong>£${product.price}</strong></td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/products/delete" method="post" style="display:inline;">
                                            <input type="hidden" name="id" value="${product.id}">
                                            <button type="submit" class="btn-del"
                                                    onclick="return confirm('Delete ${product.name}?')">
                                                <i class="fa-solid fa-trash"></i> Delete
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr class="empty-row"><td colspan="6"><i class="fa-solid fa-box-open me-2"></i>No products yet. Add one above!</td></tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <!-- ── Users Table ── -->
        <div class="section-header">
            <div class="section-title"><i class="fa-solid fa-users"></i> Registered Users</div>
        </div>
        <div class="data-card">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Full Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Role</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty users}">
                            <c:forEach var="u" items="${users}">
                                <tr>
                                    <td style="color:#aaa; font-size:0.8rem;">#${u.id}</td>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:10px;">
                                            <div style="width:34px; height:34px; border-radius:50%; background:#f0ebe5; display:flex; align-items:center; justify-content:center; font-size:0.9rem; color:#888; font-weight:600; flex-shrink:0;">
                                                ${u.firstName.substring(0,1)}
                                            </div>
                                            <span><strong>${u.firstName} ${u.lastName}</strong></span>
                                        </div>
                                    </td>
                                    <td>${u.email}</td>
                                    <td style="color:#888;">${not empty u.phone ? u.phone : '—'}</td>
                                    <td>
                                        <span class="role-badge ${u.role == 'ADMIN' ? 'admin' : 'user'}">${u.role}</span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.id == admin.id}">
                                                <span style="font-size:0.78rem; color:#aaa;"><i class="fa-solid fa-shield me-1"></i>You</span>
                                            </c:when>
                                            <c:otherwise>
                                                <form action="${pageContext.request.contextPath}/admin/users/delete" method="post" style="display:inline;">
                                                    <input type="hidden" name="id" value="${u.id}">
                                                    <button type="submit" class="btn-del"
                                                            onclick="return confirm('Delete user ${u.firstName} ${u.lastName}?')">
                                                        <i class="fa-solid fa-user-minus"></i> Remove
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr class="empty-row"><td colspan="6"><i class="fa-solid fa-users me-2"></i>No users found.</td></tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

    </div>

    <footer>&copy; 2024 SheWear.com — Admin Portal</footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
