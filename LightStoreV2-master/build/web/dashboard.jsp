<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    Object user = session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Admin Dashboard - DecorLamp</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .stats-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: var(--white);
            padding: 20px;
            border: 1px solid var(--gray);
            border-left: 3px solid var(--primary-gold);
            transition: var(--transition-normal);
        }
        .stat-card:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); }
        .stat-card h3 { font-size: 12px; color: var(--text-light); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 1px; }
        .stat-card .stat-number { font-size: 28px; font-weight: 700; color: var(--primary-gold-dark); }
        .chart-section {
            background: var(--white);
            padding: 20px;
            margin-bottom: 25px;
            border: 1px solid var(--gray);
        }
        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 10px;
        }
        .chart-buttons button {
            background: var(--gray-light);
            border: 1px solid var(--gray);
            padding: 6px 16px;
            cursor: pointer;
            transition: var(--transition-fast);
        }
        .chart-buttons button.active {
            background: var(--gradient-gold);
            border-color: var(--primary-gold);
        }
        .orders-section {
            background: var(--white);
            padding: 20px;
            border: 1px solid var(--gray);
        }
        .filter-form {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }
        .filter-form input {
            padding: 8px 12px;
            border: 1px solid var(--gray);
            width: 250px;
        }
        canvas { max-height: 350px; width: 100%; }
        @media (max-width: 768px) { .stats-row { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
<div class="container">
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard" style="color:var(--primary-gold);">DASHBOARD</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders">ĐƠN HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/customers">KHÁCH HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/categories">DANH MỤC</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/reports">THỐNG KÊ</a></li>
            <li><a href="${pageContext.request.contextPath}/Home">VỀ TRANG CHỦ</a></li>
            <li style="flex:1;"></li>
            <li><span class="user-name" style="color:var(--primary-gold);">👑 Admin: ${sessionScope.user.fullName}</span></li>
            <li><a href="#" onclick="confirmLogout(event)" class="logout-btn">Đăng xuất</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="left-menu">
            <div class="menu-title">QUẢN LÝ</div>
            <ul><li><a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a></li><li><a href="${pageContext.request.contextPath}/admin/orders">📦 Đơn hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/products">🛍️ Sản phẩm</a></li><li><a href="${pageContext.request.contextPath}/admin/customers">👥 Khách hàng</a></li><li><a href="${pageContext.request.contextPath}/admin/categories">📁 Danh mục</a></li><li><a href="${pageContext.request.contextPath}/admin/reports">📈 Thống kê</a></li></ul>
        </div>

        <div class="content">
            <div class="content-title" style="text-align:left; border-bottom:none; padding-left:0;">📊 TỔNG QUAN HỆ THỐNG</div>
            
            <div class="stats-row">
                <div class="stat-card"><h3>📦 Tổng đơn hàng</h3><div class="stat-number">${totalOrders != null ? totalOrders : 0}</div></div>
                <div class="stat-card"><h3>💰 Doanh thu</h3><div class="stat-number"><fmt:formatNumber value="${totalRevenue != null ? totalRevenue : 0}" pattern="#,##0"/>₫</div></div>
                <div class="stat-card"><h3>🛍️ Sản phẩm</h3><div class="stat-number">${totalProducts != null ? totalProducts : 0}</div></div>
                <div class="stat-card"><h3>👥 Khách hàng</h3><div class="stat-number">${totalUsers != null ? totalUsers : 0}</div></div>
            </div>

            <div class="chart-section">
                <div class="chart-header"><h3>📈 Thống kê đơn hàng</h3><div class="chart-buttons"><button data-range="week" class="active">Tuần này</button><button data-range="month">Tháng này</button><button data-range="year">Năm nay</button></div></div>
                <canvas id="orderChart"></canvas>
            </div>

            <div class="orders-section">
                <div class="chart-header"><h3>📋 Đơn hàng gần đây</h3><form class="filter-form" action="${pageContext.request.contextPath}/admin/orders" method="get"><input type="text" name="keyword" placeholder="🔍 Tìm theo mã đơn, tên KH, SĐT..." value="${param.keyword}"><button type="submit" class="btn-primary" style="padding:8px 16px;">Lọc</button><c:if test="${not empty param.keyword}"><a href="${pageContext.request.contextPath}/admin/orders" style="color:var(--primary-gold-dark);">✖️ Xóa</a></c:if></form></div>
                <table class="data-table">
                    <thead><tr><th>Mã đơn</th><th>Khách hàng</th><th>Ngày đặt</th><th>Tổng tiền</th></tr></thead>
                    <tbody><c:forEach items="${orderList}" var="order"><tr><td>#${order.id}</td><td>${order.customerName != null ? order.customerName : 'Khách vãng lai'}</td><td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td><td><fmt:formatNumber value="${order.total}" pattern="#,##0"/>₫</td></tr></c:forEach><c:if test="${empty orderList}"><tr><td colspan="4" style="text-align:center;">📭 Không có đơn hàng nào</td></tr></c:if></tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
    function confirmLogout(e) { e.preventDefault(); if(confirm('Đăng xuất?')) window.location.href='${pageContext.request.contextPath}/logout'; }
    const chartData = { week: { labels: ['T2','T3','T4','T5','T6','T7','CN'], data: [12,19,15,17,14,22,18] }, month: { labels: ['Tuần 1','Tuần 2','Tuần 3','Tuần 4'], data: [45,52,49,63] }, year: { labels: ['T1','T2','T3','T4','T5','T6','T7','T8','T9','T10','T11','T12'], data: [120,135,142,168,190,210,205,198,215,230,245,260] } };
    let myChart; const ctx = document.getElementById('orderChart').getContext('2d');
    function renderChart(range) { const data = chartData[range]; if(myChart) myChart.destroy(); myChart = new Chart(ctx, { type: 'bar', data: { labels: data.labels, datasets: [{ label: 'Số đơn hàng', data: data.data, backgroundColor: '#d4af37', borderRadius: 0 }] }, options: { responsive: true, scales: { y: { beginAtZero: true } } } }); }
    document.querySelectorAll('.chart-buttons button').forEach(btn => { btn.addEventListener('click', function() { document.querySelectorAll('.chart-buttons button').forEach(b=>b.classList.remove('active')); this.classList.add('active'); renderChart(this.getAttribute('data-range')); }); });
    renderChart('week');
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>