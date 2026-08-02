<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Đặt lại mật khẩu - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .reset-wrapper { min-height: 70vh; display: flex; align-items: center; justify-content: center; padding: 40px 20px; }
        .reset-card { max-width: 460px; width: 100%; background: var(--white); padding: 35px; border: 1px solid var(--gray); }
        .password-requirements { font-size: 11px; color: var(--text-light); margin-top: 5px; }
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
        </ul>
    </div>

    <div class="reset-wrapper">
        <div class="reset-card">
            <div class="login-header" style="text-align:center; margin-bottom:25px;"><div class="logo-icon">🔐</div><h2>Đặt lại mật khẩu</h2><p>Nhập mật khẩu mới</p></div>
            <c:if test="${not empty error}"><div class="message message-error">${error}</div></c:if>
            <form action="${pageContext.request.contextPath}/reset-password" method="post">
                <div class="form-group"><label>Mật khẩu mới:</label><input type="password" name="password" required minlength="6"><div class="password-requirements">* Ít nhất 6 ký tự</div></div>
                <div class="form-group"><label>Xác nhận mật khẩu:</label><input type="password" name="confirmPassword" required></div>
                <button type="submit" class="btn-primary" style="width:100%;">Đặt lại mật khẩu</button>
            </form>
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
</body>
</html>