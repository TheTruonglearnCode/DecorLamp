<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Giỏ hàng - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .cart-container {
            background: var(--white);
            border: 1px solid var(--gray);
            padding: 25px;
        }
        
        .cart-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .cart-table th {
            background: var(--secondary-brown);
            color: var(--white);
            padding: 12px;
            text-align: center;
            font-weight: 600;
            font-size: 13px;
        }
        
        .cart-table td {
            padding: 15px 12px;
            text-align: center;
            border-bottom: 1px solid var(--gray);
            vertical-align: middle;
        }
        
        .product-cell {
            display: flex;
            align-items: center;
            gap: 15px;
            text-align: left;
        }
        
        .product-img {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border: 1px solid var(--gray);
        }
        
        .product-name {
            font-weight: 500;
            color: var(--text-dark);
            text-decoration: none;
        }
        
        .product-name:hover {
            color: var(--primary-gold-dark);
        }
        
        .price {
            color: var(--primary-gold-dark);
            font-weight: 600;
        }
        
        .quantity-input {
            width: 70px;
            padding: 8px;
            border: 1px solid var(--gray);
            text-align: center;
            font-size: 14px;
        }
        
        .quantity-input:focus {
            outline: none;
            border-color: var(--primary-gold);
        }
        
        .subtotal {
            font-weight: 600;
            color: var(--primary-gold-dark);
        }
        
        .remove-link {
            color: var(--accent-red);
            text-decoration: none;
            font-size: 18px;
            transition: var(--transition-fast);
        }
        
        .remove-link:hover {
            color: var(--accent-red-dark);
        }
        
        .cart-summary {
            margin-top: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            padding-top: 20px;
            border-top: 1px solid var(--gray);
        }
        
        .cart-actions {
            display: flex;
            gap: 15px;
        }
        
        .total-amount {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary-gold-dark);
        }
        
        .empty-cart {
            text-align: center;
            padding: 60px;
            background: var(--gray-light);
            border: 1px solid var(--gray);
        }
        
        .empty-cart p {
            margin: 10px 0;
            color: var(--text-light);
        }
        
        .cart-wrapper {
            overflow-x: auto;
        }
        
        @media (max-width: 768px) {
            .cart-summary {
                flex-direction: column;
                text-align: center;
            }
            .cart-actions {
                justify-content: center;
            }
            .product-cell {
                flex-direction: column;
                text-align: center;
            }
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
            <li><a href="${pageContext.request.contextPath}/cart" style="color: var(--primary-gold);">GIỎ HÀNG</a></li>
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
        </div>

        <div class="content">
            <div class="content-title">GIỎ HÀNG CỦA BẠN</div>

            <c:if test="${not empty sessionScope.cartMessage}">
                <div class="message message-success">${sessionScope.cartMessage}</div>
                <c:remove var="cartMessage" scope="session"/>
            </c:if>

            <c:choose>
                <c:when test="${empty cartItems}">
                    <div class="empty-cart">
                        <p>🛒 Giỏ hàng của bạn đang trống!</p>
                        <p><a href="${pageContext.request.contextPath}/products" style="color: var(--primary-gold-dark);">→ Tiếp tục mua sắm</a></p>
                    </div>
                </c:when>
                <c:otherwise>
                    <form action="${pageContext.request.contextPath}/cart" method="post">
                        <input type="hidden" name="action" value="update">
                        
                        <div class="cart-wrapper">
                            <table class="cart-table">
                                <thead>
                                    <tr><th>Sản phẩm</th><th>Đơn giá</th><th>Số lượng</th><th>Thành tiền</th><th></th></thead>
                                <tbody>
                                    <c:forEach items="${cartItems}" var="item">
                                        <c:set var="product" value="${item.key}"/>
                                        <c:set var="quantity" value="${item.value}"/>
                                        <c:set var="subtotal" value="${product.price * quantity}"/>
                                        <tr>
                                            <td>
                                                <div class="product-cell">
                                                    <img class="product-img" src="${product.image}" alt="${product.name}" onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'">
                                                    <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" class="product-name">${product.name}</a>
                                                </div>
                                            </td>
                                            <td class="price"><fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ</td>
                                            <td>
                                                <input type="hidden" name="productId" value="${product.id}">
                                                <input class="quantity-input" type="number" name="quantity" value="${quantity}" min="0" max="99">
                                             </td>
                                            <td class="subtotal"><fmt:formatNumber value="${subtotal}" pattern="#,##0"/> VNĐ</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/cart?action=remove&productId=${product.id}" 
                                                   class="remove-link" onclick="return confirm('Xóa sản phẩm này?')">
                                                    <i class="fas fa-trash-alt"></i>
                                                </a>
                                             </td>
                                         </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <div class="cart-summary">
                            <div class="cart-actions">
                                <button type="submit" class="btn-primary">Cập nhật giỏ hàng</button>
                                <a href="${pageContext.request.contextPath}/cart?action=clear" class="btn-secondary" onclick="return confirm('Xóa toàn bộ giỏ hàng?')">Xóa tất cả</a>
                            </div>
                            <div class="cart-total">
                                <span>Tổng cộng:</span>
                                <div class="total-amount"><fmt:formatNumber value="${total}" pattern="#,##0"/> VNĐ</div>
                            </div>
                            <a href="${pageContext.request.contextPath}/checkout" class="btn-primary">Thanh toán →</a>
                        </div>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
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