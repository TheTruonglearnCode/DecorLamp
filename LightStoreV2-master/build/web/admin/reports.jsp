<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Thống kê - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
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
            <li><a href="${pageContext.request.contextPath}/admin/categories">DANH MỤC</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/reports" style="color:var(--primary-gold);">THỐNG KÊ</a></li>
            <li><a href="${pageContext.request.contextPath}/Home">VỀ TRANG CHỦ</a></li>
            <li style="flex:1;"></li><li><span class="user-name" style="color:var(--primary-gold);">👑 Admin</span></li>
            <li><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu"><div class="menu-title">QUẢN LÝ</div><ul><li><a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a></li><li><a href="${pageContext.request.contextPath}/admin/orders">📦 Đơn hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/products">🛍️ Sản phẩm</a></li><li><a href="${pageContext.request.contextPath}/admin/customers">👥 Khách hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/categories">📁 Danh mục</a></li><li><a href="${pageContext.request.contextPath}/admin/reports">📈 Thống kê</a></li></ul></div>

        <div class="content">
            <div class="content-title" style="text-align:left;">📈 THỐNG KÊ - BÁO CÁO</div>
            
            <div style="display:flex; gap:10px; margin-bottom:20px;"><a href="?type=revenue" class="${reportType == 'revenue' ? 'btn-primary' : 'btn-secondary'}" style="padding:8px 20px;">💰 Doanh thu</a><a href="?type=topProducts" class="${reportType == 'topProducts' ? 'btn-primary' : 'btn-secondary'}" style="padding:8px 20px;">🏆 Top sản phẩm</a><a href="?type=orderStats" class="${reportType == 'orderStats' ? 'btn-primary' : 'btn-secondary'}" style="padding:8px 20px;">📊 Tổng quan</a></div>
            
            <c:if test="${reportType == 'revenue'}">
                <div style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                    <h3 style="margin-bottom:15px;">💰 Doanh thu theo tháng năm ${selectedYear}</h3>
                    <canvas id="revenueChart"></canvas>
                    <form style="margin-top:15px;"><select name="year" onchange="this.form.submit()" style="padding:8px; border:1px solid var(--gray);"><option value="2023" ${selectedYear == 2023 ? 'selected' : ''}>2023</option><option value="2024" ${selectedYear == 2024 ? 'selected' : ''}>2024</option><option value="2025" ${selectedYear == 2025 ? 'selected' : ''}>2025</option></select><input type="hidden" name="type" value="revenue"></form>
                </div>
                <script>var revenueData = [<c:forEach items="${revenueData}" var="item" varStatus="status">${item[1]}${not status.last ? ',' : ''}</c:forEach>];new Chart(document.getElementById('revenueChart'),{type:'bar',data:{labels:['T1','T2','T3','T4','T5','T6','T7','T8','T9','T10','T11','T12'],datasets:[{label:'Doanh thu (VNĐ)',data:revenueData,backgroundColor:'#d4af37'}]},options:{responsive:true,scales:{y:{beginAtZero:true}}}});</script>
            </c:if>
            
            <c:if test="${reportType == 'topProducts'}">
                <div style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                    <h3 style="margin-bottom:15px;">🏆 Top sản phẩm bán chạy</h3>
                    <table class="data-table"><thead><th>STT</th><th>Sản phẩm</th><th>Số lượng</th><th>Doanh thu</th></thead><tbody><c:forEach items="${topProducts}" var="p" varStatus="st"><tr><td>${st.count}</td><td>${p[1]}</td><td>${p[2]}</td><td><fmt:formatNumber value="${p[3]}" pattern="#,##0"/>₫</td></tr></c:forEach><c:if test="${empty topProducts}"><tr><td colspan="4" style="text-align:center;">Chưa có dữ liệu</td></tr></c:if></tbody></table>
                </div>
            </c:if>
            
            <c:if test="${reportType == 'orderStats'}">
                <div style="background:var(--white); padding:20px; border:1px solid var(--gray); text-align:center;">
                    <div style="padding:30px; border-left:3px solid var(--primary-gold);"><h3>📦 Tổng đơn hàng</h3><div style="font-size:48px; font-weight:700; color:var(--primary-gold-dark);">${totalOrders}</div></div>
                </div>
            </c:if>
        </div>
    </div>
</div>
<script>function confirmLogout(e){e.preventDefault();if(confirm('Đăng xuất?'))window.location.href='${pageContext.request.contextPath}/logout';}</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>