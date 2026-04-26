import os
import re

index_path = r'src\main\webapp\WEB-INF\views\index.jsp'
home_path = r'src\main\webapp\WEB-INF\views\home.jsp'

with open(index_path, 'r', encoding='utf-8') as f:
    index_content = f.read()

with open(home_path, 'r', encoding='utf-8') as f:
    home_content = f.read()

# Extract styles from home.jsp
style_match = re.search(r'/\* ── Admin Section ── \*/(.*?)/* ── Footer ── \*/', home_content, re.DOTALL)
if not style_match:
    style_match = re.search(r'/\* ── Admin Section ── \*/(.*?)</style>', home_content, re.DOTALL)
styles_to_inject = "/* ── Admin Section ── */" + style_match.group(1)

# Inject styles into index.jsp
index_content = index_content.replace('</style>', styles_to_inject + '\n    </style>')

# Replace Navbar
navbar_replacement = """        <div class="nav-links">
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
                    <span style="font-size: 0.85rem; font-weight: 500; margin: 0 10px;">Hi, <strong>${user.firstName}</strong></span>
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
        </div>"""
index_content = re.sub(r'<div class="nav-links">.*?</div>', navbar_replacement, index_content, flags=re.DOTALL)

# Extract product section from home.jsp
prod_match = re.search(r'(<c:if test="\$\{not empty errorMessage\}">.*?)</div>\s*</div>\s*<footer>', home_content, re.DOTALL)
products_html = prod_match.group(1)

# Modify products html slightly to fit index.jsp
products_html = products_html.replace('class="admin-section"', 'class="admin-section mx-auto" style="max-width: 1100px; text-align: left;"')
products_html = products_html.replace('class="product-grid"', 'class="product-grid mx-auto" style="max-width: 1200px; text-align: left;"')

# Replace Categories section
categories_regex = r'<!-- Categories -->.*?<\/section>'
replacement_section = f"""<!-- Products Collection -->
    <section class="section" style="background:#f8f4f0; text-align:center;" id="collection">
        <div class="section-label">Explore</div>
        <h2 class="section-title">The Collection</h2>
        <p class="section-sub">From everyday essentials to statement pieces — discover your next favourite look.</p>
        
        {products_html}
    </section>"""
index_content = re.sub(categories_regex, replacement_section, index_content, flags=re.DOTALL)

# Also conditionally hide Login CTA
login_cta_regex = r'(<!-- Login CTA Panel -->.*?<\/section>)'
login_cta_replacement = """<c:if test="${empty user}">
    \\1
    </c:if>"""
index_content = re.sub(login_cta_regex, login_cta_replacement, index_content, flags=re.DOTALL)

# Extract toast script
toast_script = re.search(r'(<div class="toast-wrap" id="toastWrap"></div>.*?)</script>', home_content, re.DOTALL).group(1) + "</script>"
index_content = index_content.replace('</body>', toast_script + '\n</body>')

with open(index_path, 'w', encoding='utf-8') as f:
    f.write(index_content)

print("Merged successfully!")
