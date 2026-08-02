<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Đặt hàng thành công - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .success-container {
            text-align: center;
            max-width: 550px;
            margin: 0 auto;
            padding: 50px 35px;
            background: var(--white);
            border: 1px solid var(--gray);
        }
        .success-icon { font-size: 70px; color: var(--accent-green); margin-bottom: 20px; }
        .success-title { font-size: 28px; font-weight: 700; color: var(--primary-gold-dark); margin-bottom: 15px; }
        .success-message { font-size: 14px; color: var(--text-light); line-height: 1.6; margin-bottom: 25px; }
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

    <div class="main-content" style="justify-content: center; min-height: 60vh;">
        <div class="success-container">
            <div class="success-icon">✓</div>
            <h1 class="success-title">ĐẶT HÀNG THÀNH CÔNG!</h1>
            <div class="success-message">
                <p>Cảm ơn bạn đã mua hàng tại DecorLamp!</p>
                <p>Đơn hàng của bạn đã được ghi nhận và đang được xử lý.</p>
                <p>Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất.</p>
            </div>
            <a href="${pageContext.request.contextPath}/products" class="btn-primary">Tiếp tục mua sắm</a>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-grid">
            <div class="footer-col"><h4>DECORLAMP</h4><p>Chuyên cung cấp đèn trang trí cao cấp.</p></div>
            <div class="footer-col"><h4>SẢN PHẨM</h4><ul><li><a href="${pageContext.request.contextPath}/products?category=1">Đèn Chùm Pha Lê</a></li><li><a href="${pageContext.request.contextPath}/products?category=2">Đèn Chùm Cổ Điển</a></li><li><a href="${pageContext.request.contextPath}/products?category=3">Đèn Chùm Đồng</a></li><li><a href="${pageContext.request.contextPath}/products?category=4">Đèn Thả Trần</a></li></ul></div>
            <div class="footer-col"><h4>HỖ TRỢ</h4><ul><li><a href="#">Hướng dẫn mua hàng</a></li><li><a href="#">Chính sách vận chuyển</a></li><li><a href="#">Chính sách bảo hành</a></li></ul></div>
            <div class="footer-col"><h4>LIÊN HỆ</h4><ul><li><i class="fas fa-phone"></i> 0868.506.503</li><li><i class="fas fa-envelope"></i> decorlamp@gmail.com</li><li><i class="fas fa-map-marker-alt"></i> Số 8A Phạm Hùng, Hà Nội</li></ul></div>
        </div>
        <div class="footer-bottom"><p>© 2024 DecorLamp. All rights reserved.</p></div>
    </footer>
</div>
<script>
    function confirmLogout(event) { event.preventDefault(); if(confirm('Đăng xuất?')) window.location.href='${pageContext.request.contextPath}/logout'; }
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>