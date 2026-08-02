<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quản lý khách hàng - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<div class="container">
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">DASHBOARD</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders">ĐƠN HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/customers" style="color:var(--primary-gold);">KHÁCH HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/categories">DANH MỤC</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/reports">THỐNG KÊ</a></li>
            <li><a href="${pageContext.request.contextPath}/Home">VỀ TRANG CHỦ</a></li>
            <li style="flex:1;"></li><li><span class="user-name" style="color:var(--primary-gold);">👑 Admin</span></li>
            <li><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu"><div class="menu-title">QUẢN LÝ</div><ul><li><a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a></li><li><a href="${pageContext.request.contextPath}/admin/orders">📦 Đơn hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/products">🛍️ Sản phẩm</a></li><li><a href="${pageContext.request.contextPath}/admin/customers">👥 Khách hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/categories">📁 Danh mục</a></li><li><a href="${pageContext.request.contextPath}/admin/reports">📈 Thống kê</a></li></ul></div>

        <div class="content">
            <div class="content-title" style="text-align:left;">👥 QUẢN LÝ KHÁCH HÀNG</div>
            <div style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                <div class="chart-header" style="margin-bottom:15px;">
                    <form class="filter-form" action="${pageContext.request.contextPath}/admin/customers" method="get" style="display:flex; gap:10px;">
                        <input type="text" name="keyword" placeholder="🔍 Tìm theo tên, email, SĐT..." value="${keywordFilter}" style="padding:8px 12px; border:1px solid var(--gray); width:300px;">
                        <button type="submit" class="btn-primary" style="padding:8px 20px;">Tìm kiếm</button>
                    </form>
                </div>
                <table class="data-table">
                    <thead><tr><th>ID</th><th>Họ tên</th><th>Email</th><th>SĐT</th><th>Địa chỉ</th><th>Thao tác</th></tr></thead>
                    <tbody>
                        <c:forEach items="${customerList}" var="c"><tr><td>${c.id}</td><td>${c.fullName}</td><td>${c.email}</td><td>${c.phone != null ? c.phone : '---'}</td><td>${c.address != null ? c.address : '---'}</td><td><a href="${pageContext.request.contextPath}/admin/customers?action=delete&id=${c.id}" class="btn-danger" style="padding:4px 12px; font-size:12px;" onclick="return confirm('Xóa khách hàng ${c.fullName}?')">Xóa</a></td></tr></c:forEach>
                        <c:if test="${empty customerList}"><tr><td colspan="6" style="text-align:center;">📭 Không có khách hàng nào</td></tr></c:if>
                    </tbody>
                </table>
                <c:if test="${totalPages > 1}"><div class="pagination"><c:forEach begin="1" end="${totalPages}" var="i"><a href="?page=${i}&keyword=${keywordFilter}" class="${i == currentPage ? 'active' : ''}">${i}</a></c:forEach></div></c:if>
            </div>
        </div>
    </div>
</div>
<script>function confirmLogout(e){e.preventDefault();if(confirm('Đăng xuất?'))window.location.href='${pageContext.request.contextPath}/logout';}</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>