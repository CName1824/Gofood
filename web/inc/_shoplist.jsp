<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Cửa hàng - ImportFood Store" scope="request"/>
<main class="py-4">
    <div class="container">
        
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="home" class="text-decoration-none">Trang chủ</a></li>
                <li class="breadcrumb-item active" aria-current="page">Cửa hàng</li>
            </ol>
        </nav>

        <div class="row">
            <!-- Sidebar Filters -->
            <div class="col-lg-3 col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0">
                            <i class="fas fa-filter me-2"></i>
                            Bộ lọc sản phẩm
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="shoplist" method="get" id="filterForm">
                            

                            <!-- Categories -->
                            <div class="mb-4">
                                <label class="form-label fw-bold">Danh mục</label>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="category" value="" id="categoryAll" 
                                           ${empty param.category ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="categoryAll">Tất cả</label>
                                </div>
                                
                                <!-- Dữ liệu danh mục từ database -->
                                <c:if test="${not empty listCategory}">
                                    <c:forEach var="category" items="${listCategory}">
                                        
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="category" 
                                                   value="${category.id}" id="category${category.id}"
                                                   ${param.category == category.id.toString() ? 'checked' : ''} 
                                                   onchange="document.getElementById('filterForm').submit();">
                                            <label class="form-check-label" for="category${category.id}">
                                                ${category.name} 
                                            </label>
                                        </div>
                                    </c:forEach>
                                </c:if>
                            </div>

                            <!-- Price Range -->
                            <div class="mb-4">
                                <label class="form-label fw-bold">Khoảng giá</label>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="priceRange" value="" id="priceAll" 
                                           ${empty param.priceRange ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="priceAll">Tất cả</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="priceRange" value="0-100000" id="price1" 
                                           ${param.priceRange == '0-100000' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="price1">Dưới 100.000₫</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="priceRange" value="100000-300000" id="price2" 
                                           ${param.priceRange == '100000-300000' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="price2">100.000₫ - 300.000₫</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="priceRange" value="300000-500000" id="price3" 
                                           ${param.priceRange == '300000-500000' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="price3">300.000₫ - 500.000₫</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="priceRange" value="500000-999999999" id="price4" 
                                           ${param.priceRange == '500000-999999999' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="price4">Trên 500.000₫</label>
                                </div>
                            </div>

                            <!-- Origin Filter -->
                            <div class="mb-4">
                                <label class="form-label fw-bold">Xuất xứ</label>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="origin" value="" id="originAll" 
                                           ${empty param.origin ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="originAll">Tất cả</label>
                                </div>
                                <!-- Lấy danh sách xuất xứ từ database -->
                                <c:set var="originList" value="" />
                                <c:forEach var="product" items="${listProduct}">
                                    <c:if test="${not fn:contains(originList, product.origin) && not empty product.origin}">
                                        <c:set var="originList" value="${originList};${product.origin}" />
                                    </c:if>
                                </c:forEach>
                                
                                <!-- Hiển thị các xuất xứ phổ biến -->
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="origin" value="Norway" id="originVN" 
                                           ${param.origin == 'Norway' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="originVN">Norway</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="origin" value="Nhật Bản" id="originJP" 
                                           ${param.origin == 'Nhật Bản' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="originJP">Nhật Bản</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="origin" value="Hàn Quốc" id="originKR" 
                                           ${param.origin == 'Hàn Quốc' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="originKR">Hàn Quốc</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="origin" value="Nauy" id="originTH" 
                                           ${param.origin == 'Nauy' ? 'checked' : ''} onchange="document.getElementById('filterForm').submit();">
                                    <label class="form-check-label" for="originTH">Nauy</label>
                                </div>
                            </div>

                            <!-- Reset Filters -->
                            <div class="d-grid">
                                <a href="shoplist" class="btn btn-outline-secondary">
                                    <i class="fas fa-redo me-1"></i>
                                    Xóa bộ lọc
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Products Grid -->
            <div class="col-lg-9 col-md-8">
                
                <!-- Sort and View Options -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h4 class="mb-0">Sản phẩm</h4>
                        <small class="text-muted">
                            <!-- Đếm tổng số sản phẩm -->
                            <c:set var="totalProductsCount" value="0" />
                            <c:forEach var="product" items="${listProduct}">
                                <c:set var="totalProductsCount" value="${totalProductsCount + 1}" />
                            </c:forEach>
                            Hiển thị ${totalProductsCount} sản phẩm
                        </small>
                    </div>
                    <div class="d-flex align-items-center gap-3">
                        <form action="shoplist" method="get" class="d-flex align-items-center">
                            <!-- Preserve current filters -->
                            <input type="hidden" name="search" value="${param.search}">
                            <input type="hidden" name="category" value="${param.category}">
                            <input type="hidden" name="priceRange" value="${param.priceRange}">
                            <input type="hidden" name="origin" value="${param.origin}">
                            
                            <label class="form-label me-2 mb-0">Sắp xếp:</label>
                            <select name="sortBy" class="form-select" style="width: auto;" onchange="this.form.submit();">
                                <option value="name" ${param.sortBy == 'name' ? 'selected' : ''}>Tên A-Z</option>
                                <option value="price-asc" ${param.sortBy == 'price-asc' ? 'selected' : ''}>Giá thấp - cao</option>
                                <option value="price-desc" ${param.sortBy == 'price-desc' ? 'selected' : ''}>Giá cao - thấp</option>
                            </select>
                        </form>
                        
                    </div>
                </div>

                <!-- Products -->
                <div id="productContainer">
                    <div class="row g-4" id="productGrid">
                        <!-- Dữ liệu sản phẩm từ database -->
                        <c:choose>
                            <c:when test="${not empty listProduct}">
                                <c:forEach var="product" items="${listProduct}">
                                    <div class="col-lg-4 col-md-6 product-item">
                                        <div class="card h-100 shadow-sm product-card">
                                            <div class="position-relative">
                                                <img src="assets/img/${product.getImage()}" class="card-img-top" alt="${product.name}" 
                                                     style="height: 200px; object-fit: cover;"
                                                     onerror="this.src='https://via.placeholder.com/300x200/28a745/ffffff?text=Sản+phẩm'">
                                                
                                                <!-- Badge trạng thái -->
                                                <c:choose>
                                                    <c:when test="${product.quantity <= 0}">
                                                        <span class="badge bg-secondary position-absolute top-0 start-0 m-2">
                                                            Hết hàng
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${product.quantity < 10}">
                                                        <span class="badge bg-warning position-absolute top-0 start-0 m-2">
                                                            Sắp hết
                                                        </span>
                                                    </c:when>
                                                </c:choose>
                                                
                                                <!-- Badge xuất xứ -->
                                                <span class="badge bg-info position-absolute top-0 end-0 m-2">
                                                    ${product.origin}
                                                </span>
                                            </div>
                                            <div class="card-body d-flex flex-column">
                                                <h6 class="card-title">${product.name}</h6>
                                                <div class="mb-2">
                                                    <small class="text-muted">
                                                        <i class="fas fa-map-marker-alt me-1"></i>
                                                        Xuất xứ: ${product.origin}
                                                    </small>
                                                    <c:if test="${not empty product.option}">
                                                        <br>
                                                        <small class="text-info">
                                                            <i class="fas fa-info-circle me-1"></i>
                                                            ${product.option}
                                                        </small>
                                                    </c:if>
                                                </div>
                                                
                                                <div class="mt-auto">
                                                    <div class="d-flex align-items-center justify-content-between mb-3">
                                                        <div>
                                                            <strong class="text-success">
                                                                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"/>
                                                            </strong>
                                                        </div>
                                                        <small class="text-muted">
                                                            Còn: ${product.quantity} sản phẩm
                                                        </small>
                                                    </div>
                                                    
                                                    <div class="d-flex gap-2">
                                                        <c:choose>
                                                            <c:when test="${product.quantity > 0}">
                                                                <form action="cart" method="post" style="width: 100%">
                                                                        <input type="hidden" name="action" value="add">
                                                                        <input type="hidden" name="productId" value="${product.id}">
                                                                        <a class="btn btn-success btn-sm w-100" href="
                                                                            <c:if test="${user==null}">
                                                                                login
                                                                            </c:if>
                                                                            <c:if test="${user!=null}">
                                                                                home?id_product=${product.id}
                                                                            </c:if>
                                                                                ">
                                                                            
                                                                            <i class="fas fa-cart-plus me-1"></i>
                                                                            
                                                                            Thêm vào giỏ
                                                                        </a>
                                                                </form>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <button class="btn btn-secondary btn-sm flex-grow-1" disabled>
                                                                    <i class="fas fa-times me-1"></i>
                                                                    Hết hàng
                                                                </button>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <!-- Không có sản phẩm -->
                                <div class="col-12">    
                                    <div class="text-center py-5">
                                        <i class="fas fa-box-open fa-3x text-muted mb-3"></i>
                                        <h4 class="text-muted">Không có sản phẩm nào</h4>
                                        <p class="text-muted">Vui lòng kiểm tra lại kết nối database hoặc thêm dữ liệu sản phẩm</p>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- No Products Found -->
                    <c:if test="${empty listProduct and not empty param.search}">
                        <div class="text-center py-5">
                            <i class="fas fa-search text-muted" style="font-size: 4rem;"></i>
                            <h4 class="mt-3">Không tìm thấy sản phẩm nào</h4>
                            <p class="text-muted">Thử thay đổi từ khóa tìm kiếm hoặc bộ lọc</p>
                            <a href="shoplist" class="btn btn-success">Xem tất cả sản phẩm</a>
                        </div>
                    </c:if>
                </div>

                <!-- Simple Pagination (for demo) -->
                <nav aria-label="Product pagination" class="mt-5">
                    <ul class="pagination justify-content-center">
                        <li class="page-item active"><a class="page-link" href="#">1</a></li>
                        <li class="page-item"><a class="page-link" href="shoplist?page=2">2</a></li>
                        <li class="page-item"><a class="page-link" href="shoplist?page=3">3</a></li>
                    </ul>
                </nav>

            </div>
        </div>
    </div>
</main>