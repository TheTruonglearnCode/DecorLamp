<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>${title} - DecorLamp ✨</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-gold: #d4af37;
            --primary-gold-dark: #b8960c;
            --primary-gold-light: #f4e4a1;
            --primary-gold-glow: rgba(212, 175, 55, 0.3);
            --secondary-brown: #2c1810;
            --secondary-brown-dark: #1a0f0a;
            --secondary-brown-light: #4a2c1f;
            --accent-red: #c0392b;
            --accent-green: #27ae60;
            --accent-blue: #2980b9;
            --white: #ffffff;
            --off-white: #fef9f0;
            --gray-light: #f5f2eb;
            --gray: #e0dad3;
            --text-dark: #2c1810;
            --text-light: #6b5b4e;
            --shadow-sm: 0 2px 8px rgba(0,0,0,0.06);
            --shadow-md: 0 4px 15px rgba(0,0,0,0.1);
            --shadow-lg: 0 8px 30px rgba(0,0,0,0.12);
            --shadow-gold: 0 4px 20px rgba(212, 175, 55, 0.25);
            --gradient-gold: linear-gradient(135deg, #d4af37 0%, #b8960c 100%);
            --gradient-brown: linear-gradient(135deg, #2c1810 0%, #1a0f0a 100%);
            --gradient-light: linear-gradient(135deg, #fef9f0 0%, #f5f2eb 100%);
            --radius-sm: 8px;
            --radius-md: 12px;
            --radius-lg: 20px;
            --radius-xl: 30px;
            --transition-fast: 0.2s ease;
            --transition-normal: 0.3s ease;
            --transition-slow: 0.5s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', 'Segoe UI', sans-serif;
            background: var(--gradient-light);
            color: var(--text-dark);
            min-height: 100vh;
        }

        /* Main Menu */
        .main-menu {
            background: var(--gradient-brown);
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            box-shadow: var(--shadow-md);
        }
        .main-menu ul {
            list-style: none;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 0 30px;
            margin: 0;
            flex-wrap: wrap;
            max-width: 1440px;
            margin: 0 auto;
            gap: 5px;
        }
        .main-menu li a {
            display: block;
            color: var(--white);
            padding: 16px 24px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            text-transform: uppercase;
            transition: var(--transition-normal);
            letter-spacing: 0.5px;
            position: relative;
        }
        .main-menu li a::after {
            content: '';
            position: absolute;
            bottom: 8px;
            left: 50%;
            width: 0;
            height: 2px;
            background: var(--primary-gold);
            transition: var(--transition-normal);
            transform: translateX(-50%);
        }
        .main-menu li a:hover::after {
            width: 60%;
        }
        .main-menu li a:hover {
            color: var(--primary-gold);
            background: transparent;
        }

        .container {
            margin-top: 70px;
            max-width: 95%;
            margin-left: auto;
            margin-right: auto;
            background: transparent;
        }

        /* Search Form */
        .search-form {
            display: flex;
            align-items: center;
            margin-left: auto;
        }
        .search-form form {
            display: flex;
            background: rgba(255,255,255,0.1);
            border-radius: 50px;
            backdrop-filter: blur(5px);
        }
        .search-form input {
            padding: 10px 18px;
            border: none;
            border-radius: 50px 0 0 50px;
            outline: none;
            width: 260px;
            background: transparent;
            color: var(--white);
            font-size: 14px;
        }
        .search-form input::placeholder {
            color: rgba(255,255,255,0.7);
        }
        .search-form button {
            padding: 10px 20px;
            background: var(--gradient-gold);
            color: var(--secondary-brown);
            border: none;
            border-radius: 0 50px 50px 0;
            cursor: pointer;
            transition: var(--transition-normal);
            font-weight: 600;
        }
        .search-form button:hover {
            background: var(--primary-gold-dark);
            transform: scale(1.02);
        }

        /* Cart Info */
        .cart-info {
            margin-left: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .cart-info a {
            color: var(--white);
            text-decoration: none;
            padding: 8px 18px;
            border-radius: 50px;
            transition: var(--transition-normal);
            font-weight: 500;
        }
        .cart-info .user-name {
            background: rgba(212, 175, 55, 0.2);
            border: 1px solid var(--primary-gold);
        }
        .cart-info .logout-btn {
            background: rgba(192, 57, 43, 0.2);
            border: 1px solid var(--accent-red);
        }
        .cart-info a:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-gold);
        }

        /* Main Content */
        .main-content {
            display: flex;
            gap: 30px;
            padding: 30px 20px;
            max-width: 1440px;
            margin: 0 auto;
        }

        /* Left Menu */
        .left-menu {
            width: 280px;
            background: var(--white);
            border-radius: var(--radius-lg);
            padding: 25px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--gray);
            position: sticky;
            top: 90px;
            height: fit-content;
        }
        .menu-title {
            font-size: 18px;
            font-weight: 700;
            color: var(--secondary-brown);
            padding: 12px 0;
            margin-bottom: 15px;
            position: relative;
            display: inline-block;
        }
        .menu-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 3px;
            background: var(--gradient-gold);
            border-radius: 3px;
        }
        .left-menu ul {
            list-style: none;
            margin-bottom: 25px;
        }
        .left-menu li a {
            display: block;
            padding: 10px 0;
            color: var(--text-light);
            text-decoration: none;
            transition: var(--transition-normal);
            font-size: 14px;
            position: relative;
            padding-left: 20px;
        }
        .left-menu li a::before {
            content: '✨';
            position: absolute;
            left: 0;
            opacity: 0;
            transition: var(--transition-normal);
        }
        .left-menu li a:hover {
            color: var(--primary-gold-dark);
            padding-left: 30px;
        }
        .left-menu li a:hover::before {
            opacity: 1;
        }

        /* Content */
        .content {
            flex: 1;
        }

        .content-title {
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(135deg, var(--secondary-brown) 0%, var(--primary-gold-dark) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-align: center;
            margin-bottom: 35px;
            padding-bottom: 15px;
            position: relative;
        }
        .content-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: var(--gradient-gold);
            border-radius: 3px;
        }

        /* Filter Bar */
        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }
        .filter-tabs {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .filter-tab {
            padding: 8px 20px;
            background: var(--white);
            border: 1px solid var(--gray);
            border-radius: 50px;
            cursor: pointer;
            transition: var(--transition-normal);
            font-size: 14px;
            font-weight: 500;
            color: var(--text-light);
            text-decoration: none;
            display: inline-block;
        }
        .filter-tab:hover, .filter-tab.active {
            background: var(--gradient-gold);
            border-color: var(--primary-gold);
            color: var(--secondary-brown);
            transform: translateY(-2px);
        }
        .sort-select {
            padding: 8px 16px;
            border: 1px solid var(--gray);
            border-radius: 50px;
            background: var(--white);
            font-family: inherit;
            font-size: 14px;
            cursor: pointer;
        }

        /* Search Result Info */
        .search-result-info {
            background: linear-gradient(135deg, var(--white) 0%, var(--off-white) 100%);
            padding: 14px 24px;
            border-radius: var(--radius-md);
            margin-bottom: 25px;
            font-size: 14px;
            color: var(--text-light);
            border-left: 4px solid var(--primary-gold);
            box-shadow: var(--shadow-sm);
        }
        .search-result-info strong {
            color: var(--primary-gold-dark);
            font-weight: 700;
        }

        /* Product Grid */
        .product-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }
        .product-item {
            background: var(--white);
            border-radius: var(--radius-lg);
            overflow: hidden;
            transition: var(--transition-normal);
            box-shadow: var(--shadow-sm);
            position: relative;
        }
        .product-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: var(--gradient-gold);
            transform: scaleX(0);
            transition: var(--transition-normal);
        }
        .product-item:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
        }
        .product-item:hover::before {
            transform: scaleX(1);
        }
        .product-item a {
            display: block;
            padding: 20px;
            text-decoration: none;
            color: inherit;
        }
        .product-item img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-radius: var(--radius-md);
            transition: var(--transition-normal);
        }
        .product-item:hover img {
            transform: scale(1.05);
        }
        .product-item h4 {
            font-size: 16px;
            font-weight: 500;
            margin: 15px 0 8px;
            line-height: 1.4;
            color: var(--text-dark);
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            min-height: 48px;
        }
        .product-item .price {
            font-size: 18px;
            font-weight: 700;
            color: var(--primary-gold-dark);
        }
        .product-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background: var(--gradient-gold);
            color: var(--secondary-brown);
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 11px;
            font-weight: 600;
            z-index: 1;
        }
        .product-badge.sale {
            background: var(--accent-red);
            color: white;
        }
        .product-badge.new {
            background: var(--accent-green);
            color: white;
        }

        /* No Result */
        .no-result {
            text-align: center;
            padding: 60px;
            background: var(--white);
            border-radius: var(--radius-lg);
            grid-column: 1/-1;
            box-shadow: var(--shadow-sm);
        }
        .no-result .no-result-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.5;
        }
        .no-result p:first-child {
            font-size: 20px;
            font-weight: 600;
            color: var(--primary-gold-dark);
            margin-bottom: 10px;
        }
        .no-result p:last-child {
            color: var(--text-light);
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        .pagination a {
            display: inline-block;
            padding: 10px 16px;
            background: var(--white);
            border: 1px solid var(--gray);
            color: var(--text-light);
            text-decoration: none;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            transition: var(--transition-normal);
        }
        .pagination a:hover, .pagination a.active {
            background: var(--gradient-gold);
            color: var(--secondary-brown);
            border-color: var(--primary-gold);
            transform: translateY(-2px);
        }

        /* Footer */
        .footer {
            background: var(--gradient-brown);
            color: var(--gray);
            padding: 50px 30px 30px;
            margin-top: 60px;
            border-top: 1px solid rgba(212, 175, 55, 0.2);
        }
        .footer-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
            max-width: 1440px;
            margin-left: auto;
            margin-right: auto;
        }
        .footer-col h4 {
            color: var(--primary-gold);
            font-size: 18px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--primary-gold);
            display: inline-block;
        }
        .footer-col ul {
            list-style: none;
        }
        .footer-col ul li {
            margin-bottom: 12px;
        }
        .footer-col ul li a {
            color: var(--gray);
            text-decoration: none;
            transition: var(--transition-normal);
        }
        .footer-col ul li a:hover {
            color: var(--primary-gold);
            padding-left: 5px;
        }
        .footer-bottom {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid rgba(255,255,255,0.1);
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .product-list {
                grid-template-columns: repeat(3, 1fr);
            }
            .footer-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        @media (max-width: 768px) {
            .main-content {
                flex-direction: column;
            }
            .left-menu {
                width: 100%;
                position: static;
            }
            .product-list {
                grid-template-columns: repeat(2, 1fr);
                gap: 20px;
            }
            .search-form input {
                width: 150px;
            }
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }
            .filter-tabs {
                justify-content: center;
            }
            .sort-select {
                width: fit-content;
                margin: 0 auto;
            }
        }
        @media (max-width: 480px) {
            .product-list {
                grid-template-columns: 1fr;
            }
            .footer-grid {
                grid-template-columns: 1fr;
                text-align: center;
            }
            .footer-col h4 {
                display: block;
                text-align: center;
            }
            .content-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Main Menu -->
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/Home">🏠 TRANG CHỦ</a></li>
            <li><a href="${pageContext.request.contextPath}/products" style="color: var(--primary-gold);">✨ SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">📞 LIÊN HỆ</a></li>
            <li><a href="${pageContext.request.contextPath}/cart">🛒 GIỎ HÀNG</a></li>
            <li class="search-form">
                <form action="${pageContext.request.contextPath}/products" method="get">
                    <input type="text" name="keyword" placeholder="🔍 Tìm kiếm sản phẩm..." value="${param.keyword}">
                    <button type="submit"><i class="fas fa-search"></i> Tìm</button>
                </form>
            </li>
            <div class="cart-info">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <c:if test="${sessionScope.user.role == 'admin'}">
                            <a href="${pageContext.request.contextPath}/admin/dashboard">📊 DASHBOARD</a>
                        </c:if>
                        <a href="#" class="user-name"><i class="fas fa-user"></i> ${sessionScope.user.fullName}</a>
                        <a href="#" onclick="confirmLogout(event)" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/LoginServlet"><i class="fas fa-key"></i> Đăng nhập</a>
                        <a href="${pageContext.request.contextPath}/register"><i class="fas fa-user-plus"></i> Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </ul>
    </div>

    <script>
        function confirmLogout(event) {
            event.preventDefault();
            if (confirm('Bạn có chắc chắn muốn đăng xuất?')) {
                window.location.href = '${pageContext.request.contextPath}/logout';
            }
        }
    </script>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Left Sidebar -->
        <div class="left-menu">
            <div class="menu-title">📁 DANH MỤC</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/products?category=1">💎 Đèn Chùm Pha Lê</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=2">🕰️ Đèn Chùm Cổ Điển</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=3">🏺 Đèn Chùm Đồng</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=4">✨ Đèn Thả Trần</a></li>
            </ul>
            <div class="menu-title">🏷️ THỂ LOẠI</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/products?tag=new">🌟 Hàng mới</a></li>
                <li><a href="${pageContext.request.contextPath}/products?tag=bestseller">🔥 Bán chạy</a></li>
                <li><a href="${pageContext.request.contextPath}/products?tag=sale">💰 Giảm giá</a></li>
            </ul>
            <div class="menu-title">📞 HỖ TRỢ</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/about">📖 Giới thiệu</a></li>
                <li><a href="${pageContext.request.contextPath}/contact">💬 Liên hệ</a></li>
                <li><a href="#">🚚 Chính sách vận chuyển</a></li>
                <li><a href="#">🔧 Bảo hành - Đổi trả</a></li>
            </ul>
        </div>

        <!-- Content -->
        <div class="content">
            <div class="content-title">${title}</div>

            <!-- Filter Bar -->
            <div class="filter-bar">
                <div class="filter-tabs">
                    <a href="${pageContext.request.contextPath}/products" class="filter-tab ${empty param.category and empty param.tag ? 'active' : ''}">✨ Tất cả</a>
                    <a href="${pageContext.request.contextPath}/products?tag=new" class="filter-tab ${param.tag == 'new' ? 'active' : ''}">🌟 Hàng mới</a>
                    <a href="${pageContext.request.contextPath}/products?tag=bestseller" class="filter-tab ${param.tag == 'bestseller' ? 'active' : ''}">🔥 Bán chạy</a>
                    <a href="${pageContext.request.contextPath}/products?tag=sale" class="filter-tab ${param.tag == 'sale' ? 'active' : ''}">💰 Giảm giá</a>
                </div>
                <select class="sort-select" id="sortSelect">
                    <option value="default">📌 Sắp xếp theo</option>
                    <option value="price_asc">💰 Giá tăng dần</option>
                    <option value="price_desc">💰 Giá giảm dần</option>
                    <option value="name_asc">🔤 Tên A-Z</option>
                    <option value="name_desc">🔤 Tên Z-A</option>
                </select>
            </div>

            <!-- Search Result Info -->
            <c:if test="${not empty param.keyword}">
                <div class="search-result-info">
                    🔍 Tìm thấy <strong>${fn:length(listP)}</strong> sản phẩm cho từ khóa "<strong>${param.keyword}</strong>"
                </div>
            </c:if>

            <!-- Product Grid -->
            <div class="product-list" id="productList">
                <c:forEach items="${listP}" var="p">
                    <div class="product-item" data-price="${p.price}" data-name="${p.name}">
                        <c:if test="${p.tag == 'sale'}">
                            <div class="product-badge sale">🔥 GIẢM GIÁ</div>
                        </c:if>
                        <c:if test="${p.tag == 'new'}">
                            <div class="product-badge new">🌟 HÀNG MỚI</div>
                        </c:if>
                        <c:if test="${p.tag == 'bestseller'}">
                            <div class="product-badge">🏆 BESTSELLER</div>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${p.image}" alt="${p.name}" onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'">
                            <h4>${p.name}</h4>
                            <p class="price"><fmt:formatNumber value="${p.price}" pattern="#,##0"/>₫</p>
                        </a>
                    </div>
                </c:forEach>

                <c:if test="${empty listP}">
                    <div class="no-result">
                        <div class="no-result-icon">🔍</div>
                        <p>😅 Không tìm thấy sản phẩm nào</p>
                        <p>Vui lòng thử lại với từ khóa khác hoặc xem các danh mục sản phẩm khác!</p>
                    </div>
                </c:if>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="pagination">
                    <c:if test="${currentPage > 1}">
                        <a href="?page=${currentPage-1}&keyword=${param.keyword}&category=${categoryFilter}&tag=${tagFilter}">« Trước</a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <a href="?page=${i}&keyword=${param.keyword}&category=${categoryFilter}&tag=${tagFilter}" class="${i == currentPage ? 'active' : ''}">${i}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?page=${currentPage+1}&keyword=${param.keyword}&category=${categoryFilter}&tag=${tagFilter}">Sau »</a>
                    </c:if>
                </div>
            </c:if>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-grid">
            <div class="footer-col">
                <h4>✨ DECORLAMP</h4>
                <p style="margin-top: 10px;">Chuyên cung cấp đèn trang trí cao cấp, đèn chùm pha lê, đèn cổ điển, đèn đồng - Mang ánh sáng sang trọng đến mọi không gian.</p>
            </div>
            <div class="footer-col">
                <h4>🛍️ SẢN PHẨM</h4>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/products?category=1">💎 Đèn Chùm Pha Lê</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=2">🕰️ Đèn Chùm Cổ Điển</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=3">🏺 Đèn Chùm Đồng</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=4">✨ Đèn Thả Trần</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>📞 HỖ TRỢ</h4>
                <ul>
                    <li><a href="#">📖 Hướng dẫn mua hàng</a></li>
                    <li><a href="#">🚚 Chính sách vận chuyển</a></li>
                    <li><a href="#">🔧 Chính sách bảo hành</a></li>
                    <li><a href="#">💳 Phương thức thanh toán</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>📍 LIÊN HỆ</h4>
                <ul>
                    <li><i class="fas fa-phone"></i> 0868.506.503</li>
                    <li><i class="fas fa-phone"></i> 0981.983.003</li>
                    <li><i class="fas fa-envelope"></i> decorlamp@gmail.com</li>
                    <li><i class="fas fa-map-marker-alt"></i> Số 8A Phạm Hùng, Hà Nội</li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2024 DecorLamp. All rights reserved. | Thiết kế bởi Đặng Minh Quốc, Lại Thế Trường, Lê Anh Tuấn</p>
        </div>
    </footer>
</div>

<!-- Sort Functionality Script -->
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const sortSelect = document.getElementById('sortSelect');
        if (sortSelect) {
            sortSelect.addEventListener('change', function() {
                const productList = document.getElementById('productList');
                const products = Array.from(productList.children);
                const sortValue = this.value;
                
                if (sortValue === 'default') return;
                
                products.sort((a, b) => {
                    if (sortValue === 'price_asc') {
                        return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
                    } else if (sortValue === 'price_desc') {
                        return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
                    } else if (sortValue === 'name_asc') {
                        return a.dataset.name.localeCompare(b.dataset.name, 'vi');
                    } else if (sortValue === 'name_desc') {
                        return b.dataset.name.localeCompare(a.dataset.name, 'vi');
                    }
                    return 0;
                });
                
                products.forEach(product => productList.appendChild(product));
            });
        }
    });
</script>

<jsp:include page="chatbot.jsp" />
</body>
</html>