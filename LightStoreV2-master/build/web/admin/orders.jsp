<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quản lý đơn hàng - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<div class="container">
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">DASHBOARD</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders" style="color:var(--primary-gold);">ĐƠN HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/customers">KHÁCH HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/categories">DANH MỤC</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/reports">THỐNG KÊ</a></li>
            <li><a href="${pageContext.request.contextPath}/Home">VỀ TRANG CHỦ</a></li>
            <li style="flex:1;"></li>
            <li><span class="user-name" style="color:var(--primary-gold);">👑 Admin</span></li>
            <li><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu">
            <div class="menu-title">QUẢN LÝ</div>
            <ul><li><a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a></li><li><a href="${pageContext.request.contextPath}/admin/orders">📦 Đơn hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/products">🛍️ Sản phẩm</a></li><li><a href="${pageContext.request.contextPath}/admin/customers">👥 Khách hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/categories">📁 Danh mục</a></li><li><a href="${pageContext.request.contextPath}/admin/reports">📈 Thống kê</a></li></ul>
        </div>

        <div class="content">
            <div class="content-title" style="text-align:left;">📦 QUẢN LÝ ĐƠN HÀNG</div>
            
            <div class="orders-section" style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                <div class="chart-header" style="margin-bottom:15px;">
                    <form class="filter-form" action="${pageContext.request.contextPath}/admin/orders" method="get" style="display:flex; gap:10px;">
                        <input type="text" name="keyword" placeholder="🔍 Tìm theo mã đơn, tên KH, SĐT..." value="${keywordFilter}" style="padding:8px 12px; border:1px solid var(--gray); width:280px;">
                        <button type="submit" class="btn-primary" style="padding:8px 20px;">Tìm kiếm</button>
                        <c:if test="${not empty keywordFilter}"><a href="${pageContext.request.contextPath}/admin/orders" style="color:var(--primary-gold-dark);">✖️ Xóa</a></c:if>
                    </form>
                </div>
                
                <table class="data-table">
                    <thead><tr><th>Mã đơn</th><th>Khách hàng</th><th>SĐT</th><th>Địa chỉ</th><th>Ngày đặt</th><th>Tổng tiền</th></tr></thead>
                    <tbody>
                        <c:forEach items="${orderList}" var="order">
                            <tr><td>#${order.id}</td><td>${order.customerName != null ? order.customerName : 'Khách vãng lai'}</td><td>${order.phone != null ? order.phone : '---'}</td><td>${order.address != null ? order.address : '---'}</td><td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td><td><fmt:formatNumber value="${order.total}" pattern="#,##0"/>₫</td></tr>
                        </c:forEach>
                        <c:if test="${empty orderList}"><tr><td colspan="6" style="text-align:center; padding:40px;">📭 Không có đơn hàng nào</td></tr></c:if>
                    </tbody>
                </table>
                
                <c:if test="${totalPages > 1}"><div class="pagination"><c:forEach begin="1" end="${totalPages}" var="i"><a href="?page=${i}&keyword=${keywordFilter}" class="${i == currentPage ? 'active' : ''}">${i}</a></c:forEach></div></c:if>
            </div>
        </div>
    </div>
</div>
<script>
    function confirmLogout(e) { e.preventDefault(); if(confirm('Đăng xuất?')) window.location.href='${pageContext.request.contextPath}/logout'; }
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>