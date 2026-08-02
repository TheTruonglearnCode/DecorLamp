<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>${product.name} - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .product-detail-container {
            display: flex;
            gap: 40px;
            background: var(--white);
            padding: 30px;
            border: 1px solid var(--gray);
        }
        .product-detail-image {
            flex: 1;
            text-align: center;
        }
        .product-detail-image img {
            max-width: 100%;
            border: 1px solid var(--gray);
        }
        .product-detail-info {
            flex: 1;
        }
        .product-detail-info h1 {
            font-size: 26px;
            color: var(--secondary-brown);
            margin-bottom: 15px;
        }
        .product-price {
            font-size: 28px;
            color: var(--primary-gold-dark);
            font-weight: bold;
            margin: 20px 0;
            padding: 15px 0;
            border-top: 1px solid var(--gray);
            border-bottom: 1px solid var(--gray);
        }
        .product-description {
            margin: 20px 0;
            line-height: 1.6;
            color: var(--text-light);
        }
        .product-meta {
            margin: 20px 0;
            padding: 15px;
            background: var(--gray-light);
            border: 1px solid var(--gray);
        }
        .quantity-box {
            display: flex;
            align-items: center;
            gap: 15px;
            margin: 20px 0;
        }
        .quantity-box input {
            width: 80px;
            padding: 10px;
            border: 1px solid var(--gray);
            text-align: center;
        }
        .btn-buy-now {
            background: var(--accent-green);
            color: white;
            border: none;
            padding: 12px 30px;
            font-weight: 600;
            cursor: pointer;
            margin-left: 10px;
        }
        .btn-buy-now:hover {
            background: #1e7e34;
        }
        @media (max-width: 768px) {
            .product-detail-container { flex-direction: column; }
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
            <div class="content-title">CHI TIẾT SẢN PHẨM</div>
            <c:if test="${not empty sessionScope.cartMessage}"><div class="message message-success">${sessionScope.cartMessage}<c:remove var="cartMessage" scope="session"/></div></c:if>

            <div class="product-detail-container">
                <div class="product-detail-image"><img src="${product.image}" alt="${product.name}" onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'"></div>
                <div class="product-detail-info">
                    <h1>${product.name}</h1>
                    <div class="product-price"><fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ</div>
                    <div class="product-description"><h3>Mô tả sản phẩm:</h3><p>${product.description != null ? product.description : 'Chưa có mô tả cho sản phẩm này.'}</p></div>
                    <div class="product-meta"><p><strong>Mã sản phẩm:</strong> #${product.id}</p></div>
                    <form action="${pageContext.request.contextPath}/cart" method="post">
                        <input type="hidden" name="action" value="add"><input type="hidden" name="productId" value="${product.id}">
                        <div class="quantity-box"><label>Số lượng:</label><input type="number" name="quantity" value="1" min="1" max="99"></div>
                        <div><button type="submit" class="btn-primary">🛒 Thêm vào giỏ hàng</button><button type="button" class="btn-buy-now" onclick="buyNow()">💳 Mua ngay</button></div>
                    </form>
                    <a href="${pageContext.request.contextPath}/products" style="display: inline-block; margin-top: 20px; color: var(--primary-gold-dark);">← Quay lại danh sách</a>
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
    function buyNow() { var quantity = document.querySelector('input[name="quantity"]').value; window.location.href = '${pageContext.request.contextPath}/buy-now?id=${product.id}&quantity=' + quantity; }
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>