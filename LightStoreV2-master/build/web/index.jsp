<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>DecorLamp - Đèn Trang Trí Cao Cấp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        /* Hero Section */
        .hero-section {
            position: relative;
            height: 65vh;
            min-height: 480px;
            background: linear-gradient(135deg, rgba(44,24,16,0.85) 0%, rgba(26,15,10,0.7) 100%), url('${pageContext.request.contextPath}/images/banner2.png');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            margin-bottom: 40px;
        }
        
        .hero-content {
            color: var(--white);
            max-width: 750px;
            padding: 20px;
        }
        
        .hero-content h1 {
            font-size: 52px;
            font-weight: 800;
            margin-bottom: 15px;
            font-family: 'Playfair Display', serif;
        }
        
        .hero-content h1 span {
            color: var(--primary-gold);
        }
        
        .hero-content p {
            font-size: 16px;
            margin-bottom: 25px;
            opacity: 0.9;
        }
        
        .hero-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
        }
        
        /* Policy Bar */
        .policy-bar {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            padding: 30px;
            background: var(--white);
            margin-bottom: 45px;
            border: 1px solid var(--gray);
        }
        
        .policy-item {
            text-align: center;
            padding: 15px;
            transition: var(--transition-normal);
        }
        
        .policy-item:hover {
            transform: translateY(-2px);
            background: var(--gray-light);
        }
        
        .policy-icon {
            width: 50px;
            height: 50px;
            background: var(--gradient-gold);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 12px;
            font-size: 24px;
            color: var(--secondary-brown);
        }
        
        .policy-item h4 {
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 5px;
            color: var(--secondary-brown);
        }
        
        .policy-item p {
            font-size: 12px;
            color: var(--text-light);
        }
        
        /* Section Title */
        .section-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--secondary-brown);
            margin-bottom: 25px;
            padding-left: 12px;
            border-left: 4px solid var(--primary-gold);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        /* Category Cards */
        .category-section {
            margin-bottom: 50px;
        }
        
        .category-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }
        
        .category-card {
            position: relative;
            overflow: hidden;
            height: 220px;
            cursor: pointer;
            border: 1px solid var(--gray);
        }
        
        .category-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: var(--transition-normal);
        }
        
        .category-card:hover img {
            transform: scale(1.05);
        }
        
        .category-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(to top, rgba(0,0,0,0.8), transparent);
            padding: 15px;
            text-align: center;
        }
        
        .category-overlay h3 {
            color: var(--white);
            font-size: 16px;
            margin-bottom: 8px;
            font-weight: 600;
        }
        
        .category-overlay .btn-category {
            background: var(--primary-gold);
            color: var(--secondary-brown);
            padding: 5px 15px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            transition: var(--transition-normal);
        }
        
        .category-overlay .btn-category:hover {
            background: var(--white);
        }
        
        /* Blog Section */
        .blog-section {
            background: var(--white);
            padding: 40px;
            margin: 45px 0;
            border: 1px solid var(--gray);
        }
        
        .blog-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
        }
        
        .blog-card {
            background: var(--off-white);
            border: 1px solid var(--gray);
            transition: var(--transition-normal);
        }
        
        .blog-card:hover {
            transform: translateY(-3px);
            border-color: var(--primary-gold);
        }
        
        .blog-image {
            height: 160px;
            overflow: hidden;
        }
        
        .blog-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: var(--transition-normal);
        }
        
        .blog-card:hover .blog-image img {
            transform: scale(1.05);
        }
        
        .blog-content {
            padding: 16px;
        }
        
        .blog-content h3 {
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 8px;
            line-height: 1.4;
        }
        
        .blog-content p {
            font-size: 12px;
            color: var(--text-light);
            margin-bottom: 12px;
            line-height: 1.5;
        }
        
        .read-more {
            color: var(--primary-gold-dark);
            text-decoration: none;
            font-weight: 600;
            font-size: 12px;
        }
        
        .read-more:hover {
            color: var(--primary-gold);
        }
        
        @media (max-width: 1024px) {
            .policy-bar { grid-template-columns: repeat(2, 1fr); }
            .category-grid { grid-template-columns: repeat(2, 1fr); }
            .blog-grid { grid-template-columns: repeat(2, 1fr); }
        }
        
        @media (max-width: 768px) {
            .hero-content h1 { font-size: 36px; }
            .hero-buttons { flex-direction: column; align-items: center; }
            .policy-bar { grid-template-columns: 1fr; }
            .category-grid { grid-template-columns: 1fr; }
            .blog-grid { grid-template-columns: 1fr; }
            .blog-section { padding: 25px; }
        }
    </style>
</head>
<body>

<!-- Hero Section -->
<div class="hero-section">
    <div class="hero-content">
        <h1>DecorLamp <span>✨</span><br>Ánh Sáng Cho Mọi Nhà</h1>
        <p>Khám phá bộ sưu tập đèn trang trí cao cấp - Pha lê, cổ điển, đồng</p>
        <div class="hero-buttons">
            <a href="${pageContext.request.contextPath}/products" class="btn-primary">Khám phá ngay</a>
            <a href="${pageContext.request.contextPath}/contact" class="btn-secondary">Tư vấn miễn phí</a>
        </div>
    </div>
</div>

<div class="container">
    <!-- Main Menu -->
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/Home">TRANG CHỦ</a></li>
            <li><a href="${pageContext.request.contextPath}/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">LIÊN HỆ</a></li>
            <li><a href="${pageContext.request.contextPath}/cart">GIỎ HÀNG</a></li>
            <li class="search-form">
                <form action="${pageContext.request.contextPath}/products" method="get">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..." value="${param.keyword}">
                    <button type="submit"><i class="fas fa-search"></i> Tìm</button>
                </form>
            </li>
            <div class="cart-info">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <c:if test="${sessionScope.user.role == 'admin'}">
                            <a href="${pageContext.request.contextPath}/admin/dashboard">DASHBOARD</a>
                        </c:if>
                        <a href="#" class="user-name"><i class="fas fa-user"></i> ${sessionScope.user.fullName}</a>
                        <a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/LoginServlet">Đăng nhập</a>
                        <a href="${pageContext.request.contextPath}/register">Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </ul>
    </div>

    <div class="main-content">
        <!-- Left Sidebar -->
        <div class="left-menu">
            <div class="menu-title">DANH MỤC</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/products?category=1">Đèn Chùm Pha Lê</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=2">Đèn Chùm Cổ Điển</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=3">Đèn Chùm Đồng</a></li>
                <li><a href="${pageContext.request.contextPath}/products?category=4">Đèn Thả Trần</a></li>
            </ul>
            <div class="menu-title">NỔI BẬT</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/products?tag=new">Hàng mới</a></li>
                <li><a href="${pageContext.request.contextPath}/products?tag=bestseller">Bán chạy</a></li>
                <li><a href="${pageContext.request.contextPath}/products?tag=sale">Giảm giá</a></li>
            </ul>
            <div class="menu-title">HỖ TRỢ</div>
            <ul>
                <li><a href="${pageContext.request.contextPath}/about">Giới thiệu</a></li>
                <li><a href="${pageContext.request.contextPath}/contact">Liên hệ</a></li>
            </ul>
        </div>

        <!-- Right Content -->
        <div class="content">
            <!-- Policy Bar -->
            <div class="policy-bar">
                <div class="policy-item">
                    <div class="policy-icon"><i class="fas fa-gem"></i></div>
                    <h4>Hàng chính hãng</h4>
                    <p>100% chất lượng cao cấp</p>
                </div>
                <div class="policy-item">
                    <div class="policy-icon"><i class="fas fa-truck"></i></div>
                    <h4>Giao hàng miễn phí</h4>
                    <p>Toàn quốc, lắp đặt tận nơi</p>
                </div>
                <div class="policy-item">
                    <div class="policy-icon"><i class="fas fa-shield-alt"></i></div>
                    <h4>Bảo hành 24 tháng</h4>
                    <p>Đổi mới nếu lỗi sản xuất</p>
                </div>
                <div class="policy-item">
                    <div class="policy-icon"><i class="fas fa-headset"></i></div>
                    <h4>Hỗ trợ 24/7</h4>
                    <p>Tư vấn chuyên nghiệp</p>
                </div>
            </div>

            <!-- Category Section -->
            <div class="category-section">
                <h2 class="section-title">KHÁM PHÁ BỘ SƯU TẬP</h2>
                <div class="category-grid">
                    <div class="category-card">
                        <img src="${pageContext.request.contextPath}/images/den-pha-le.jpg" onerror="this.src='https://placehold.co/400x250/e0dad3/6b5b4e?text=Pha+Le'">
                        <div class="category-overlay">
                            <h3>Pha Lê Cao Cấp</h3>
                            <a href="${pageContext.request.contextPath}/products?category=1" class="btn-category">Xem ngay</a>
                        </div>
                    </div>
                    <div class="category-card">
                        <img src="${pageContext.request.contextPath}/images/den-co-dien.jpg" onerror="this.src='https://placehold.co/400x250/e0dad3/6b5b4e?text=Co+Dien'">
                        <div class="category-overlay">
                            <h3>Cổ Điển Sang Trọng</h3>
                            <a href="${pageContext.request.contextPath}/products?category=2" class="btn-category">Xem ngay</a>
                        </div>
                    </div>
                    <div class="category-card">
                        <img src="${pageContext.request.contextPath}/images/den-dong.jpg" onerror="this.src='https://placehold.co/400x250/e0dad3/6b5b4e?text=Dong'">
                        <div class="category-overlay">
                            <h3>Đèn Đồng Nghệ Thuật</h3>
                            <a href="${pageContext.request.contextPath}/products?category=3" class="btn-category">Xem ngay</a>
                        </div>
                    </div>
                    <div class="category-card">
                        <img src="${pageContext.request.contextPath}/images/den-tha-tran.jpg" onerror="this.src='https://placehold.co/400x250/e0dad3/6b5b4e?text=Tha+Tran'">
                        <div class="category-overlay">
                            <h3>Đèn Thả Trần</h3>
                            <a href="${pageContext.request.contextPath}/products?category=4" class="btn-category">Xem ngay</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sản phẩm nổi bật -->
            <h2 class="section-title">SẢN PHẨM NỔI BẬT</h2>
            <div class="product-grid">
                <c:forEach items="${listP}" var="p" begin="0" end="7">
                    <div class="product-item">
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${p.image}" alt="${p.name}" onerror="this.src='https://placehold.co/300x200/e0dad3/6b5b4e?text=No+Image'">
                            <h4>${p.name}</h4>
                            <p class="price"><fmt:formatNumber value="${p.price}" pattern="#,##0"/>₫</p>
                        </a>
                    </div>
                </c:forEach>
            </div>

            <!-- Hàng mới -->
            <h2 class="section-title">HÀNG MỚI</h2>
            <div class="product-grid">
                <c:forEach items="${newProducts}" var="p" begin="0" end="7">
                    <div class="product-item">
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${p.image}" alt="${p.name}" onerror="this.src='https://placehold.co/300x200/e0dad3/6b5b4e?text=No+Image'">
                            <h4>${p.name}</h4>
                            <p class="price"><fmt:formatNumber value="${p.price}" pattern="#,##0"/>₫</p>
                        </a>
                    </div>
                </c:forEach>
            </div>

            <!-- Bán chạy -->
            <h2 class="section-title">BÁN CHẠY</h2>
            <div class="product-grid">
                <c:forEach items="${bestsellerProducts}" var="p" begin="0" end="7">
                    <div class="product-item">
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${p.image}" alt="${p.name}" onerror="this.src='https://placehold.co/300x200/e0dad3/6b5b4e?text=No+Image'">
                            <h4>${p.name}</h4>
                            <p class="price"><fmt:formatNumber value="${p.price}" pattern="#,##0"/>₫</p>
                        </a>
                    </div>
                </c:forEach>
            </div>

            <!-- Blog Section -->
            <div class="blog-section">
                <h2 class="section-title" style="border-left: none; text-align: center; padding-left: 0;">BLOG - KIẾN THỨC ÁNH SÁNG</h2>
                <div class="blog-grid">
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="${pageContext.request.contextPath}/images/bo-tui-3-cau-hoi-hay-gap-khi-su-dung-den-pha-le-dung-phong-thuy.jpg" onerror="this.src='https://placehold.co/400x200/e0dad3/6b5b4e?text=Blog'">
                        </div>
                        <div class="blog-content">
                            <h3>Bỏ túi 3 câu hỏi hay gặp khi sử dụng đèn pha lê đúng phong thủy</h3>
                            <p>Hiện nay, có rất nhiều câu hỏi xoay quanh mẫu đèn pha lê...</p>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="${pageContext.request.contextPath}/images/casani-the-gioi-den-trang-tri-gia-re-chat-luong.jpg" onerror="this.src='https://placehold.co/400x200/e0dad3/6b5b4e?text=Blog'">
                        </div>
                        <div class="blog-content">
                            <h3>Casani - Thế giới đèn trang trí giá rẻ, chất lượng</h3>
                            <p>Bạn đang muốn mua đèn led trang trí cho căn nhà...</p>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="${pageContext.request.contextPath}/images/tong-hop-cac-cach-phoi-mau-den-trang-tri-noi-that.jpg" onerror="this.src='https://placehold.co/400x200/e0dad3/6b5b4e?text=Blog'">
                        </div>
                        <div class="blog-content">
                            <h3>Tổng hợp các cách phối màu đèn trang trí nội thất</h3>
                            <p>Hiện nay nhu cầu sử dụng các loại đèn trang trí ngày càng phổ biến...</p>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="${pageContext.request.contextPath}/images/45.jpg" onerror="this.src='https://placehold.co/400x200/e0dad3/6b5b4e?text=Blog'">
                        </div>
                        <div class="blog-content">
                            <h3>Những lưu ý khi lựa chọn đèn trang trí cho văn phòng</h3>
                            <p>Hiện nay nhiều công ty ưu tiên lắp đèn trang trí...</p>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>
                <div style="text-align: center; margin-top: 30px;">
                    <a href="#" class="btn-primary">Xem tất cả bài viết</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-grid">
            <div class="footer-col">
                <h4>DECORLAMP</h4>
                <p style="margin-top: 10px;">Chuyên cung cấp đèn trang trí cao cấp, đèn chùm pha lê, đèn cổ điển, đèn đồng.</p>
            </div>
            <div class="footer-col">
                <h4>SẢN PHẨM</h4>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/products?category=1">Đèn Chùm Pha Lê</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=2">Đèn Chùm Cổ Điển</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=3">Đèn Chùm Đồng</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=4">Đèn Thả Trần</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>HỖ TRỢ</h4>
                <ul>
                    <li><a href="#">Hướng dẫn mua hàng</a></li>
                    <li><a href="#">Chính sách vận chuyển</a></li>
                    <li><a href="#">Chính sách bảo hành</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>LIÊN HỆ</h4>
                <ul>
                    <li><i class="fas fa-phone"></i> 0868.506.503</li>
                    <li><i class="fas fa-envelope"></i> decorlamp@gmail.com</li>
                    <li><i class="fas fa-map-marker-alt"></i> Số 8A Phạm Hùng, Hà Nội</li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2024 DecorLamp. All rights reserved. | Đặng Minh Quốc, Lại Thế Trường, Lê Anh Tuấn</p>
        </div>
    </footer>
</div>

<script>
    function confirmLogout(event) {
        event.preventDefault();
        if (confirm('Bạn có chắc chắn muốn đăng xuất?')) {
            window.location.href = '${pageContext.request.contextPath}/logout';
        }
    }
</script>

<jsp:include page="chatbot.jsp" />
</body>
</html>