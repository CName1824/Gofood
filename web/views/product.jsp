<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<c:import url="/inc/admin_nav.jsp"/>
<div class="container mt-4">
    <h2>Quản lý sản phẩm</h2>
    
    <!-- Nút thêm mới -->
    <button type="button" class="btn btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#productModal" 
            onclick="openAddModal();">Thêm sản phẩm</button>

    <!-- Bảng sản phẩm -->
    <table class="table table-bordered table-hover">
        <thead class="table-light">
        <tr>
            <th>ID</th>
            <th>Tên</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <th>Ảnh</th>
            <th>Danh mục</th>
            <th>Xuất xứ</th>
            <th>Option</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="product" items="${listProduct}">
            <tr>
                <td>${product.id}</td>
                <td>${product.name}</td>
                <td>${product.price}</td>
                <td>${product.quantity}</td>
                <td><img src="assets/img/${product.image}" alt="${product.name}" width="50"></td>
                <td>${product.getIdcategory()}</td>
                <td>${product.origin}</td>
                <td>${product.option}</td>
                <td>
                    <button class="btn btn-sm btn-warning" onclick="openEditModal(${product.id}, '${product.name}', ${product.price}, ${product.quantity}, '${product.image}', ${product.idcategory}, '${product.origin}', '${product.option}');">Sửa</button>
                    <a href="product?action=delete&id=${product.id}" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn xóa?');">Xóa</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<!-- Modal Thêm/Sửa sản phẩm -->
<div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="product" method="post" >
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="productModalLabel">Thêm sản phẩm</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="id" id="productId">
                    
                    <div class="mb-3">
                        <label class="form-label">Tên sản phẩm</label>
                        <input type="text" class="form-control" name="name" id="productName" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Giá</label>
                        <input type="number" class="form-control" name="price" id="productPrice" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Số lượng</label>
                        <input type="number" class="form-control" name="quantity" id="productQuantity" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Ảnh (tên file)</label>
                        <input type="text" class="form-control" name="image" id="productImage" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Danh mục (ID)</label>
                        <input type="number" class="form-control" name="idcategory" id="productCategory" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Xuất xứ</label>
                        <input type="text" class="form-control" name="origin" id="productOrigin">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Đóng gói</label>
                        <input type="text" class="form-control" name="option" id="productPackage">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Lưu</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                </div>
            </div>
        </form>
    </div>
</div>
<!-- Modal Cập nhật sản phẩm -->
<div class="modal fade" id="updateProductModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <form action="updateProduct" method="post">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">Cập nhật sản phẩm</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <!-- ẩn ID để biết sản phẩm nào -->
          <label class="form-label">Tên sản phẩm</label>
          <input type="text" name="name" id="update-name" class="form-control mb-2" required>
          <label class="form-label">Giá</label>
          <input type="number" name="price" id="update-price" class="form-control mb-2" required>
          <label class="form-label">Số lượng</label>
          <input type="number" name="quantity" id="update-quantity" class="form-control mb-2" required>
          <label class="form-label">Ảnh</label>
          <input type="text" name="image" id="update-image" class="form-control mb-2">
          <label class="form-label">Danh mục</label>
          <input type="number" name="idcategory" id="update-idcategory" class="form-control mb-2">
          <label class="form-label">Xuất xứ</label>
          <input type="text" name="origin" id="update-origin" class="form-control mb-2">
          <label class="form-label">Phân loại</label>
          <input type="text" name="option" id="update-option" class="form-control mb-2">
          
          <input type="hidden" name="id" id="update-id">

        </div>
        <div class="modal-footer">
          <button type="submit" class="btn btn-primary">Cập nhật</button>
        </div>
      </div>
    </form>
  </div>
</div>

<script>
    function openAddModal() {
        document.getElementById('productModalLabel').innerText = "Thêm sản phẩm";
        document.getElementById('productId').value = "";
        document.getElementById('productName').value = "";
        document.getElementById('productPrice').value = "";
        document.getElementById('productQuantity').value = "";
        document.getElementById('productImage').value = "";
        document.getElementById('productCategory').value = "";
        document.getElementById('productOrigin').value = "";
        document.getElementById('productPackage').value = "";
    }

    function openEditModal(id, name, price, quantity, image, idCategory, origin, option) {
        document.getElementById('update-id').value = id;
        document.getElementById('update-name').value = name;
        document.getElementById('update-price').value = price;
        document.getElementById('update-quantity').value = quantity;
        document.getElementById('update-image').value = image;
        document.getElementById('update-idcategory').value = idCategory;
        document.getElementById('update-origin').value = origin;
        document.getElementById('update-option').value = option;

        var modal = new bootstrap.Modal(document.getElementById('updateProductModal'));
        modal.show();
    }
</script>

</body>
</html>
