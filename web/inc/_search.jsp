<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<main class="py-5">
    <div class="container">
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="home" class="text-decoration-none">Trang chủ</a></li>
                <li class="breadcrumb-item active" aria-current="page">Tìm kiếm</li>
            </ol>
        </nav>
<!-<!-- Products Section -->
        <section class="mb-5">
            <!-- Dữ liệu sản phẩm từ database -->              
                        <div class="category-section mb-5">
                            <div class="row align-items-center mb-4">
                                <div class="col">
                                    <h2 class="mb-0">
                                        <i class="fas fa-tag text-primary me-2"></i>
                                        Kết quả tìm kiếm
                                    </h2>
                                </div>
                            </div>
                            <div class="category-products-container border rounded p-3 mb-4" style="background-color: #f8f9fa;">
                                <div class="row g-4">
                                    <!-- Đếm số sản phẩm trong danh mục -->
                                    <c:forEach var="product" items="${listProduct}">
                                            <div class="col-lg-3 col-md-4 col-sm-6">
                                                <div class="card h-100 shadow-sm product-card">
                                                    <div class="position-relative">
                                                        <img src="assets/img/${product.getImage()}" class="card-img-top" alt="${product.name}" 
                                                             style="height: 200px; object-fit: cover;"
                                                             onerror="this.src='https://via.placeholder.com/300x200/28a745/ffffff?text=${category.name}'">
                                                        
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
                                                            <div class="d-flex align-items-center justify-content-between mb-2">
                                                                <div>
                                                                    <strong class="text-success">
                                                                        <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"/>
                                                                    </strong>
                                                                </div>
                                                                <small class="text-muted">
                                                                    Còn: ${product.quantity} sản phẩm
                                                                </small>
                                                            </div>
                                                            <c:choose>
                                                                <c:when test="${product.quantity > 0}">
                                                                    <form action="cart" method="post">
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
                                                                    <button class="btn btn-secondary btn-sm w-100" disabled>
                                                                        <i class="fas fa-times me-1"></i>
                                                                        Hết hàng
                                                                    </button>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                    </c:forEach>
                                    
                                    <!-- Hiển thị thông báo nếu danh mục không có sản phẩm -->
                                    <c:if test="${empty listProduct}">
                                        <div class="col-12">
                                            <div class="text-center py-4">
                                                <i class="fas fa-box-open fa-3x text-muted mb-3"></i>
                                                <h5 class="text-muted">Không tìm thấy bất kỳ kết quả nào với từ khóa trên.</h5>
                                           </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>
        </section>
        <!-- Newsletter Section -->
        <section class="bg-success text-white py-5 rounded">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6">
                        <h3 class="mb-2">Đăng ký nhận tin khuyến mãi</h3>
                        <p class="mb-0">Nhận thông báo về các sản phẩm mới và ưu đãi đặc biệt</p>
                    </div>
                    <div class="col-lg-6">
                        <form action="newsletter" method="post" class="d-flex gap-2">
                            <input type="email" name="email" class="form-control" placeholder="Nhập email của bạn" required>
                            <button type="submit" class="btn btn-light btn-nowrap">
                                <i class="fas fa-paper-plane me-1"></i>
                                Đăng ký
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </section>

    </div>
</main>
