<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Giới thiệu - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .about-container {
            background: var(--white);
            padding: 35px;
            border: 1px solid var(--gray);
        }
        .about-title {
            font-size: 28px;
            color: var(--secondary-brown);
            text-align: center;
            margin-bottom: 25px;
            font-family: 'Playfair Display', serif;
        }
        .about-section { margin-bottom: 30px; }
        .about-section h2 {
            color: var(--primary-gold-dark);
            margin-bottom: 12px;
            padding-left: 10px;
            border-left: 3px solid var(--primary-gold);
            font-size: 20px;
        }
        .about-section p { line-height: 1.6; color: var(--text-light); margin-bottom: 12px; }
        .about-image { text-align: center; margin: 25px 0; }
        .about-image img { max-width: 100%; border: 1px solid var(--gray); }
        .values-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin: 30px 0;
        }
        .value-item {
            text-align: center;
            padding: 20px;
            background: var(--gray-light);
            border: 1px solid var(--gray);
            transition: var(--transition-normal);
        }
        .value-item:hover { transform: translateY(-3px); border-color: var(--primary-gold); }
        .value-icon { font-size: 40px; margin-bottom: 12px; }
        .value-item h3 { color: var(--primary-gold-dark); margin-bottom: 8px; font-size: 16px; }
        @media (max-width: 768px) { .values-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
<div class="container">
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/Home">TRANG CHỦ</a></li>
            <li><a href="${pageContext.request.contextPath}/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">LIÊN HỆ</a></li>
            <li><a href="${pageContext.request.contextPath}/cart">GIỎ HÀNG</a></li>
            <li class="search-form"><form action="${pageContext.request.contextPath}/products" method="get"><input type="text" name="keyword" placeholder="Tìm kiếm..."><button type="submit"><i class="fas fa-search"></i> Tìm</button></form></li>
            <div class="cart-info"><c:choose><c:when test="${not empty sessionScope.user}"><c:if test="${sessionScope.user.role == 'admin'}"><a href="${pageContext.request.contextPath}/admin/dashboard">DASHBOARD</a></c:if><a href="#" class="user-name"><i class="fas fa-user"></i> ${sessionScope.user.fullName}</a><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></c:when><c:otherwise><a href="${pageContext.request.contextPath}/LoginServlet">Đăng nhập</a><a href="${pageContext.request.contextPath}/register">Đăng ký</a></c:otherwise></c:choose></div>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu">
            <div class="menu-title">DANH MỤC</div>
            <ul><li><a href="${pageContext.request.contextPath}/products?category=1">Đèn Chùm Pha Lê</a></li><li><a href="${pageContext.request.contextPath}/products?category=2">Đèn Chùm Cổ Điển</a></li><li><a href="${pageContext.request.contextPath}/products?category=3">Đèn Chùm Đồng</a></li><li><a href="${pageContext.request.contextPath}/products?category=4">Đèn Thả Trần</a></li></ul>
            <div class="menu-title">HỖ TRỢ</div>
            <ul><li><a href="${pageContext.request.contextPath}/about">Giới thiệu</a></li><li><a href="${pageContext.request.contextPath}/contact">Liên hệ</a></li></ul>
        </div>

        <div class="content">
            <div class="about-container">
                <h1 class="about-title">✨ Về DecorLamp ✨</h1>
                <div class="about-image"><img src="${pageContext.request.contextPath}/images/about.jpg" onerror="this.src='https://placehold.co/800x400/e0dad3/6b5b4e?text=DecorLamp'"></div>
                <div class="about-section"><h2>Về chúng tôi</h2><p>DecorLamp là thương hiệu chuyên cung cấp các sản phẩm đèn trang trí cao cấp, đèn chùm pha lê, đèn cổ điển, đèn đồng... Với hơn 10 năm kinh nghiệm, chúng tôi tự hào mang đến sản phẩm chất lượng với giá cạnh tranh.</p></div>
                <div class="about-section"><h2>Sứ mệnh</h2><p>Mang ánh sáng chất lượng cao đến mọi không gian sống của người Việt. Cam kết sản phẩm chính hãng, bảo hành dài hạn, dịch vụ chuyên nghiệp.</p></div>
                <div class="values-grid">
                    <div class="value-item"><div class="value-icon">💎</div><h3>Chất lượng</h3><p>Sản phẩm chính hãng, kiểm định nghiêm ngặt</p></div>
                    <div class="value-item"><div class="value-icon">🚚</div><h3>Giao hàng nhanh</h3><p>Giao hàng toàn quốc, lắp đặt tận nơi</p></div>
                    <div class="value-item"><div class="value-icon">🔧</div><h3>Bảo hành chu đáo</h3><p>Bảo hành 24 tháng, hỗ trợ kỹ thuật 24/7</p></div>
                </div>
                <div class="about-section"><h2>Hệ thống showroom</h2><p><strong>Hà Nội:</strong> Số 8A Phạm Hùng, Nam Từ Liêm<br><strong>TP.HCM:</strong> Số 73 Ỷ Lan, Tân Phú<br><strong>Hotline:</strong> 0965.69.8866<br><strong>Email:</strong> decorlamp@gmail.com</p></div>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-grid">
            <div class="footer-col"><h4>DECORLAMP</h4><p>Chuyên cung cấp đèn trang trí cao cấp.</p></div>
            <div class="footer-col"><h4>SẢN PHẨM</h4><ul><li><a href="${pageContext.request.contextPath}/products?category=1">Đèn Chùm Pha Lê</a></li><li><a href="${pageContext.request.contextPath}/products?category=2">Đèn Chùm Cổ Điển</a></li><li><a href="${pageContext.request.contextPath}/products?category=3">Đèn Chùm Đồng</a></li><li><a href="${pageContext.request.contextPath}/products?category=4">Đèn Thả Trần</a></li></ul></div>
            <div class="footer-col"><h4>HỖ TRỢ</h4><ul><li><a href="#">Hướng dẫn mua hàng</a></li><li><a href="#">Chính sách vận chuyển</a></li><li><a href="#">Chính sách bảo hành</a></li></ul></div>
            <div class="footer-col"><h4>LIÊN HỆ</h4><ul><li><i class="fas fa-phone"></i> 0868.506.503</li><li><i class="fas fa-envelope"></i> decorlamp@gmail.com</li><li><i class="fas fa-map-marker-alt"></i> Số 8A Phạm Hùng, Hà Nội</li></ul></div>
        </div>
        <div class="footer-bottom"><p>© 2024 DecorLamp. All rights reserved. | Đặng Minh Quốc, Lại Thế Trường, Lê Anh Tuấn</p></div>
    </footer>
</div>
<script>
    function confirmLogout(event) { event.preventDefault(); if(confirm('Đăng xuất?')) window.location.href='${pageContext.request.contextPath}/logout'; }
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>