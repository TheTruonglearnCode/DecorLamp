<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quản lý danh mục - Admin</title>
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
            <li><a href="${pageContext.request.contextPath}/admin/customers">KHÁCH HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/categories" style="color:var(--primary-gold);">DANH MỤC</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/reports">THỐNG KÊ</a></li>
            <li><a href="${pageContext.request.contextPath}/Home">VỀ TRANG CHỦ</a></li>
            <li style="flex:1;"></li><li><span class="user-name" style="color:var(--primary-gold);">👑 Admin</span></li>
            <li><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu"><div class="menu-title">QUẢN LÝ</div><ul><li><a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a></li><li><a href="${pageContext.request.contextPath}/admin/orders">📦 Đơn hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/products">🛍️ Sản phẩm</a></li><li><a href="${pageContext.request.contextPath}/admin/customers">👥 Khách hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/categories">📁 Danh mục</a></li><li><a href="${pageContext.request.contextPath}/admin/reports">📈 Thống kê</a></li></ul></div>

        <div class="content">
            <div class="content-title" style="text-align:left;">📁 QUẢN LÝ DANH MỤC</div>
            <div style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                <form class="add-form" action="${pageContext.request.contextPath}/admin/categories" method="post" style="display:flex; gap:10px; margin-bottom:20px;">
                    <input type="hidden" name="action" value="add">
                    <input type="text" name="name" placeholder="Tên danh mục mới" required style="padding:10px; border:1px solid var(--gray); flex:1;">
                    <button type="submit" class="btn-primary">➕ Thêm danh mục</button>
                </form>
                <table class="data-table">
                    <thead><tr><th>ID</th><th>Tên danh mục</th><th>Thao tác</th></tr></thead>
                    <tbody>
                        <c:forEach items="${categoryList}" var="c">
                            <tr>
                                <td>${c.id}</td>
                                <td><form action="${pageContext.request.contextPath}/admin/categories" method="post" style="display:flex; gap:8px; align-items:center;"><input type="hidden" name="action" value="edit"><input type="hidden" name="id" value="${c.id}"><input type="text" name="name" value="${c.name}" style="padding:6px; border:1px solid var(--gray);"><button type="submit" class="btn-primary" style="padding:6px 12px;">✏️ Sửa</button></form></td>
                                <td><a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${c.id}" class="btn-danger" style="padding:6px 12px;" onclick="return confirm('Xóa danh mục này?')">🗑️ Xóa</a></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script>function confirmLogout(e){e.preventDefault();if(confirm('Đăng xuất?'))window.location.href='${pageContext.request.contextPath}/logout';}</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>