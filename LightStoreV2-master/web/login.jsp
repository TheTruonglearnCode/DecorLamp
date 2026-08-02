<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Đăng nhập - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .login-wrapper {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        
        .login-card {
            max-width: 460px;
            width: 100%;
            background: var(--white);
            padding: 40px;
            border: 1px solid var(--gray);
            box-shadow: var(--shadow-md);
        }
        
        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .login-header .logo-icon {
            font-size: 48px;
            margin-bottom: 12px;
        }
        
        .login-header h2 {
            font-size: 26px;
            color: var(--secondary-brown);
            margin-bottom: 6px;
            font-family: 'Playfair Display', serif;
        }
        
        .login-header p {
            color: var(--text-light);
            font-size: 13px;
        }
        
        .input-group {
            margin-bottom: 20px;
            position: relative;
        }
        
        .input-group i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--primary-gold);
            font-size: 16px;
        }
        
        .input-group input {
            width: 100%;
            padding: 12px 12px 12px 42px;
            border: 1px solid var(--gray);
            font-size: 14px;
            transition: var(--transition-normal);
            font-family: inherit;
        }
        
        .input-group input:focus {
            outline: none;
            border-color: var(--primary-gold);
        }
        
        .options-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 13px;
        }
        
        .remember-me {
            display: flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
        }
        
        .forgot-link {
            color: var(--primary-gold-dark);
            text-decoration: none;
        }
        
        .forgot-link:hover {
            text-decoration: underline;
        }
        
        .btn-login {
            width: 100%;
            padding: 12px;
            background: var(--gradient-gold);
            border: none;
            color: var(--secondary-brown);
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: var(--transition-normal);
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .btn-login:hover {
            background: var(--primary-gold-dark);
        }
        
        .register-link {
            text-align: center;
            font-size: 13px;
            color: var(--text-light);
        }
        
        .register-link a {
            color: var(--primary-gold-dark);
            text-decoration: none;
            font-weight: 600;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        .social-login {
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid var(--gray);
            text-align: center;
        }
        
        .social-login p {
            font-size: 12px;
            color: var(--text-light);
            margin-bottom: 12px;
        }
        
        .social-icons {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .social-icons a {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: var(--gray-light);
            color: var(--secondary-brown);
            font-size: 18px;
            transition: var(--transition-normal);
            border: 1px solid var(--gray);
        }
        
        .social-icons a:hover {
            background: var(--gradient-gold);
            border-color: var(--primary-gold);
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Main Menu -->
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/Home">TRANG CHỦ</a></li>
            <li><a href="${pageContext.request.contextPath}/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">LIÊN HỆ</a></li>
            <li><a href="${pageContext.request.contextPath}/cart">GIỎ HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/register">ĐĂNG KÝ</a></li>
            <li class="search-form">
                <form action="${pageContext.request.contextPath}/products" method="get">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..." value="${param.keyword}">
                    <button type="submit"><i class="fas fa-search"></i> Tìm</button>
                </form>
            </li>
        </ul>
    </div>

    <div class="login-wrapper">
        <div class="login-card">
            <div class="login-header">
                <div class="logo-icon">✨</div>
                <h2>Đăng nhập</h2>
                <p>Đăng nhập để trải nghiệm không gian ánh sáng</p>
            </div>
            
            <c:if test="${param.reset == 'success'}">
                <div class="message message-success">✅ Đặt lại mật khẩu thành công! Vui lòng đăng nhập.</div>
            </c:if>
            <c:if test="${not empty mess}">
                <div class="message message-error">${mess}</div>
            </c:if>
            <c:if test="${not empty sessionScope.successMess}">
                <div class="message message-success">${sessionScope.successMess}</div>
                <c:remove var="successMess" scope="session"/>
            </c:if>

            <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
                <div class="input-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Email" required>
                </div>
                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Mật khẩu" required>
                </div>
                <div class="options-row">
                    <label class="remember-me">
                        <input type="checkbox" name="remember"> Ghi nhớ
                    </label>
                    <a href="${pageContext.request.contextPath}/forgot-password" class="forgot-link">Quên mật khẩu?</a>
                </div>
                <button type="submit" class="btn-login">ĐĂNG NHẬP</button>
            </form>
            
            <div class="register-link">
                Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a>
            </div>
            
            <div class="social-login">
                <p>Hoặc đăng nhập bằng</p>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                    <a href="#"><i class="fab fa-google"></i></a>
                    <a href="#"><i class="fab fa-zalo"></i></a>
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
</body>
</html>