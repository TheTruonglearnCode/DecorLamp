<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Thanh toán - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .checkout-container {
            display: flex;
            gap: 30px;
        }
        .checkout-info {
            flex: 1;
            background: var(--white);
            padding: 25px;
            border: 1px solid var(--gray);
        }
        .checkout-cart {
            flex: 1;
            background: var(--white);
            padding: 25px;
            border: 1px solid var(--gray);
        }
        .checkout-info h3, .checkout-cart h3 {
            color: var(--secondary-brown);
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--primary-gold);
            font-size: 18px;
        }
        .cart-item {
            display: flex;
            gap: 15px;
            padding: 12px 0;
            border-bottom: 1px solid var(--gray);
        }
        .cart-item img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border: 1px solid var(--gray);
        }
        .total {
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 2px solid var(--primary-gold);
        }
        .total strong {
            color: var(--primary-gold-dark);
            font-size: 22px;
        }
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 25px;
        }
        @media (max-width: 768px) {
            .checkout-container { flex-direction: column; }
            .button-group { flex-direction: column; }
        }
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
            <div class="menu-title">NỔI BẬT</div>
            <ul><li><a href="${pageContext.request.contextPath}/products?tag=new">Hàng mới</a></li><li><a href="${pageContext.request.contextPath}/products?tag=bestseller">Bán chạy</a></li><li><a href="${pageContext.request.contextPath}/products?tag=sale">Giảm giá</a></li></ul>
        </div>

        <div class="content">
            <div class="content-title">THANH TOÁN</div>
            <c:if test="${not empty error}"><div class="message message-error">${error}</div></c:if>

            <div class="checkout-container">
                <div class="checkout-info">
                    <h3>Thông tin giao hàng</h3>
                    <form action="${pageContext.request.contextPath}/checkout" method="post" id="checkoutForm">
                        <div class="form-group"><label>Họ và tên *</label><input type="text" name="fullName" value="${sessionScope.user.fullName}" required></div>
                        <div class="form-group"><label>Số điện thoại *</label><input type="tel" name="phone" value="${sessionScope.user.phone}" required></div>
                        <div class="form-group"><label>Địa chỉ giao hàng *</label><input type="text" name="address" value="${sessionScope.user.address}" required></div>
                        <div class="form-group"><label>Ghi chú</label><textarea name="note" rows="3" placeholder="Ghi chú về đơn hàng..."></textarea></div>
                        <div class="button-group">
                            <button type="submit" class="btn-primary">Xác nhận đặt hàng</button>
                            <a href="${pageContext.request.contextPath}/cart" class="btn-secondary">Hủy bỏ</a>
                        </div>
                    </form>
                </div>
                <div class="checkout-cart">
                    <h3>Đơn hàng của bạn</h3>
                    <c:forEach items="${cartItems}" var="item">
                        <div class="cart-item">
                            <img src="${item.key.image}" onerror="this.src='https://placehold.co/60'">
                            <div style="flex:1"><strong>${item.key.name}</strong><br>Số lượng: ${item.value}<br><fmt:formatNumber value="${item.key.price}" pattern="#,##0"/> VNĐ</div>
                            <div><strong><fmt:formatNumber value="${item.key.price * item.value}" pattern="#,##0"/> VNĐ</strong></div>
                        </div>
                    </c:forEach>
                    <div class="total">Tổng cộng: <strong><fmt:formatNumber value="${total}" pattern="#,##0"/> VNĐ</strong></div>
                </div>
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
        <div class="footer-bottom"><p>© 2024 DecorLamp. All rights reserved.</p></div>
    </footer>
</div>
<script>
    function confirmLogout(event) { event.preventDefault(); if(confirm('Đăng xuất?')) window.location.href='${pageContext.request.contextPath}/logout'; }
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>