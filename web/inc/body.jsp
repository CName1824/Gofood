<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<main class="py-5">
    <div class="container">
        
        <!-- Features Section -->
        <section class="mb-5">
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="text-center">
                        <div class="mb-3">
                            <i class="fas fa-shipping-fast text-success" style="font-size: 3rem;"></i>
                        </div>
                        <h5>Giao hàng nhanh</h5>
                        <p class="text-muted">Giao hàng trong 24h tại TP.Hue</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="text-center">
                        <div class="mb-3">
                            <i class="fas fa-shield-alt text-success" style="font-size: 3rem;"></i>
                        </div>
                        <h5>Chất lượng đảm bảo</h5>
                        <p class="text-muted">100% hàng chính hãng, có tem nhập khẩu</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="text-center">
                        <div class="mb-3">
                            <i class="fas fa-phone-alt text-success" style="font-size: 3rem;"></i>
                        </div>
                        <h5>Hỗ trợ 24/7</h5>
                        <p class="text-muted">Tư vấn và chăm sóc khách hàng</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="text-center">
                        <div class="mb-3">
                            <i class="fas fa-undo-alt text-success" style="font-size: 3rem;"></i>
                        </div>
                        <h5>Đổi trả dễ dàng</h5>
                        <p class="text-muted">Đổi trả trong vòng 7 ngày</p>
                    </div>
                </div>
            </div>
        </section>

                <!-- Categories Section -->
        <section class="mb-5">
            <div class="row align-items-center mb-4">
                <div class="col">
                    <h2 class="mb-0">
                        <i class="fas fa-th-large text-primary me-2"></i>
                        Danh mục sản phẩm
                    </h2>
                    <p class="text-muted mb-0">Khám phá theo danh mục</p>
                </div>
            </div>

            <div class="row g-4">
                <!-- Dữ liệu danh mục sẽ lấy từ database -->
                <c:choose>
                    <c:when test="${not empty listCategory}">
                        <c:forEach var="category" items="${listCategory}" begin="0" end="5">
                            <div class="col-lg-4 col-md-6">
                                <a href="${pageContext.request.contextPath}/shoplist?idCategory=${category.id}" class="text-decoration-none">
                                    <div class="card bg-light h-100 category-card">
                                        <div class="card-body text-center py-4">                 
                                            <h5 class="card-title text-dark">${category.name}</h5>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </c:forEach>
                    </c:when>
                </c:choose>
            </div>
        </section>
<!-- Products by Category Section -->
        <section class="mb-5">
            <!-- Dữ liệu danh mục và sản phẩm từ database -->
            <c:choose>
                <c:when test="${not empty listCategory}">
                    <c:forEach var="category" items="${listCategory}">
                        <div class="category-section mb-5">
                            <div class="row align-items-center mb-4">
                                <div class="col">
                                    <h2 class="mb-0">
                                        <i class="fas fa-tag text-primary me-2"></i>
                                        ${category.name}
                                    </h2>
                                    <p class="text-muted mb-0">Khám phá các sản phẩm ${category.name} chất lượng</p>
                                </div>
                                <div class="col-auto">
                                    <a href="${pageContext.request.contextPath}/shoplist?idCategory=${category.id}" class="btn btn-outline-success">
                                        Xem thêm <i class="fas fa-arrow-right ms-1"></i>
                                    </a>
                                </div>
                            </div>

                            <!-- Container cho sản phẩm của danh mục ${category.name} -->
                            <div class="category-products-container border rounded p-3 mb-4" style="background-color: #f8f9fa;">
                                <div class="row g-4">
                                    <!-- Đếm số sản phẩm trong danh mục -->
                                    <c:set var="productCount" value="0" />
                                    <c:forEach var="product" items="${listProduct}">
                                        <c:if test="${product.idcategory == category.id && productCount < 8}">
                                            <c:set var="productCount" value="${productCount + 1}" />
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
                                                        
                                                        <!-- Badge danh mục -->
                                                        <span class="badge bg-primary position-absolute top-0 end-0 m-2">
                                                            ${category.name}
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
                                        </c:if>
                                    </c:forEach>
                                    
                                    <!-- Hiển thị thông báo nếu danh mục không có sản phẩm -->
                                    <c:if test="${productCount == 0}">
                                        <div class="col-12">
                                            <div class="text-center py-4">
                                                <i class="fas fa-box-open fa-3x text-muted mb-3"></i>
                                                <h5 class="text-muted">Chưa có sản phẩm trong danh mục ${category.name}</h5>
                                                <p class="text-muted">Vui lòng quay lại sau hoặc xem các danh mục khác</p>
                                            </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <!-- Placeholder khi chưa có dữ liệu từ database -->
                    <div class="text-center py-5">
                        <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                        <h4 class="text-muted">Không có dữ liệu danh mục</h4>
                        <p class="text-muted">Vui lòng kiểm tra lại kết nối database hoặc thêm dữ liệu danh mục</p>
                    </div>
                </c:otherwise>
            </c:choose>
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
