<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quên mật khẩu - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .forgot-wrapper { min-height: 70vh; display: flex; align-items: center; justify-content: center; padding: 40px 20px; }
        .forgot-card { max-width: 460px; width: 100%; background: var(--white); padding: 35px; border: 1px solid var(--gray); }
        .reset-link-box { background: var(--gray-light); padding: 15px; margin-top: 20px; border-left: 3px solid var(--primary-gold); word-break: break-all; }
        .reset-link-box a { color: var(--primary-gold-dark); font-size: 12px; }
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
            <li><a href="${pageContext.request.contextPath}/LoginServlet">ĐĂNG NHẬP</a></li>
            <li class="search-form"><form action="${pageContext.request.contextPath}/products" method="get"><input type="text" name="keyword" placeholder="Tìm kiếm..."><button type="submit"><i class="fas fa-search"></i> Tìm</button></form></li>
        </ul>
    </div>

    <div class="forgot-wrapper">
        <div class="forgot-card">
            <div class="login-header" style="text-align:center; margin-bottom:25px;"><div class="logo-icon">🔐</div><h2>Quên mật khẩu?</h2><p>Nhập email để đặt lại mật khẩu</p></div>
            <c:if test="${not empty message}"><div class="message message-success">${message}</div></c:if>
            <c:if test="${not empty error}"><div class="message message-error">${error}</div></c:if>
            
            <c:if test="${empty verificationCode}">
                <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                    <div class="form-group"><label>Email đăng ký:</label><input type="email" name="email" value="${email}" placeholder="example@email.com" required></div>
                    <button type="submit" class="btn-primary" style="width:100%;">Gửi yêu cầu</button>
                </form>
            </c:if>
            
            <c:if test="${not empty verificationCode}">
                <div class="reset-link-box"><p>� Mã xác nhận của bạn:</p><p style="font-size:24px; font-weight:bold; letter-spacing:3px; text-align:center; color:var(--primary-gold-dark);">${verificationCode}</p><p style="margin-top:10px; font-size:11px;">⏰ Có hiệu lực 15 phút</p></div>
                <form action="${pageContext.request.contextPath}/forgot-password" method="post" style="margin-top:20px;">
                    <div class="form-group"><label>Nhập mã xác nhận:</label><input type="text" name="code" placeholder="Nhập 6 số" required maxlength="6" pattern="[0-9]{6}" style="text-align:center; letter-spacing:3px; font-size:18px;"></div>
                    <button type="submit" class="btn-primary" style="width:100%;">Xác nhận</button>
                </form>
            </c:if>
            
            <div class="back-link" style="text-align:center; margin-top:20px;"><a href="${pageContext.request.contextPath}/LoginServlet" style="color:var(--primary-gold-dark);">← Quay lại đăng nhập</a></div>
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