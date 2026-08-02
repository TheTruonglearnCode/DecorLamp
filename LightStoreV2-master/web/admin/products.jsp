<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quản lý sản phẩm - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <style>
        .product-table img { width: 50px; height: 50px; object-fit: cover; border: 1px solid var(--gray); }
        .modal { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; }
        .modal-content { background: var(--white); width: 500px; margin: 50px auto; padding: 25px; border: 1px solid var(--gray); }
        .modal-content input, .modal-content textarea, .modal-content select { width: 100%; padding: 8px; margin-bottom: 12px; border: 1px solid var(--gray); }
        .close { float: right; font-size: 24px; cursor: pointer; }
    </style>
</head>
<body>
<div class="container">
    <div class="main-menu">
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">DASHBOARD</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders">ĐƠN HÀNG</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products" style="color:var(--primary-gold);">SẢN PHẨM</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/customers">KHÁCH HÀNG</a></li>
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
            <div class="content-title" style="text-align:left;">🛍️ QUẢN LÝ SẢN PHẨM</div>
            <div style="background:var(--white); padding:20px; border:1px solid var(--gray);">
                <button class="btn-primary" onclick="openAddModal()" style="margin-bottom:20px;">➕ Thêm sản phẩm</button>
                <form class="filter-form" action="${pageContext.request.contextPath}/admin/products" method="get" style="display:flex; gap:10px; margin-bottom:20px; flex-wrap:wrap;">
                    <input type="text" name="keyword" placeholder="Tìm theo tên..." value="${keywordFilter}" style="padding:8px; border:1px solid var(--gray); width:200px;">
                    <select name="category" style="padding:8px; border:1px solid var(--gray);"><option value="">Tất cả</option><c:forEach items="${categories}" var="c"><option value="${c.id}" ${categoryFilter == c.id ? 'selected' : ''}>${c.name}</option></c:forEach></select>
                    <button type="submit" class="btn-primary">🔍 Tìm kiếm</button>
                </form>
                <table class="data-table product-table">
                    <thead><tr><th>ID</th><th>Ảnh</th><th>Tên</th><th>Giá</th><th>Danh mục</th><th>Tag</th><th>Thao tác</th></tr></thead>
                    <tbody><c:forEach items="${productList}" var="p"><tr><td>${p.id}</td><td><img src="${p.image}" onerror="this.src='https://placehold.co/50'"></td><td>${p.name}</td><td><fmt:formatNumber value="${p.price}" pattern="#,##0"/>₫</td><td>${p.categoryId}</td><td>${p.tag}</td><td><button class="btn-primary" style="padding:4px 10px; font-size:12px;" onclick="openEditModal(${p.id},'${p.name}',${p.price},'${p.image}','${p.description}','${p.tag}',${p.categoryId})">✏️ Sửa</button> <button class="btn-danger" style="padding:4px 10px; font-size:12px;" onclick="deleteProduct(${p.id},'${p.name}')">🗑️ Xóa</button></td></tr></c:forEach><c:if test="${empty productList}"><tr><td colspan="7" style="text-align:center;">📭 Không có sản phẩm nào</td></tr></c:if></tbody>
                </table>
                <c:if test="${totalPages > 1}"><div class="pagination"><c:forEach begin="1" end="${totalPages}" var="i"><a href="?page=${i}&keyword=${keywordFilter}&category=${categoryFilter}" class="${i == currentPage ? 'active' : ''}">${i}</a></c:forEach></div></c:if>
            </div>
        </div>
    </div>
</div>

<div id="productModal" class="modal"><div class="modal-content"><span class="close" onclick="closeModal()">&times;</span><h3 id="modalTitle">Thêm sản phẩm</h3><form id="productForm" method="post"><input type="hidden" name="action" id="formAction"><input type="hidden" name="id" id="productId"><input type="text" name="name" id="productName" placeholder="Tên sản phẩm" required><input type="number" name="price" id="productPrice" placeholder="Giá" required><input type="text" name="image" id="productImage" placeholder="URL hình ảnh"><textarea name="description" id="productDescription" rows="3" placeholder="Mô tả"></textarea><select name="tag" id="productTag"><option value="">Chọn tag</option><option value="new">Hàng mới</option><option value="bestseller">Bán chạy</option><option value="sale">Giảm giá</option></select><select name="categoryId" id="productCategory"><option value="">Chọn danh mục</option><c:forEach items="${categories}" var="c"><option value="${c.id}">${c.name}</option></c:forEach></select><button type="submit" class="btn-primary">Lưu</button><button type="button" class="btn-secondary" onclick="closeModal()">Hủy</button></form></div></div>

<script>
    function confirmLogout(e){e.preventDefault();if(confirm('Đăng xuất?'))window.location.href='${pageContext.request.contextPath}/logout';}
    function deleteProduct(id,name){if(confirm('Xóa sản phẩm "'+name+'"?'))window.location.href='${pageContext.request.contextPath}/admin/products?action=delete&id='+id;}
    function openAddModal(){document.getElementById('modalTitle').innerText='Thêm sản phẩm';document.getElementById('formAction').value='add';document.getElementById('productForm').reset();document.getElementById('productModal').style.display='block';document.getElementById('productForm').action='${pageContext.request.contextPath}/admin/products';}
    function openEditModal(id,name,price,image,desc,tag,cid){document.getElementById('modalTitle').innerText='Sửa sản phẩm';document.getElementById('formAction').value='edit';document.getElementById('productId').value=id;document.getElementById('productName').value=name;document.getElementById('productPrice').value=price;document.getElementById('productImage').value=image;document.getElementById('productDescription').value=desc;document.getElementById('productTag').value=tag;document.getElementById('productCategory').value=cid;document.getElementById('productModal').style.display='block';document.getElementById('productForm').action='${pageContext.request.contextPath}/admin/products';}
    function closeModal(){document.getElementById('productModal').style.display='none';}
</script>
<jsp:include page="chatbot.jsp" />
</body>
</html>