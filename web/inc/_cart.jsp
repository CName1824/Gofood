<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Main Content -->
<main class="py-4">
    <div class="container">
        
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="home" class="text-decoration-none">Trang chủ</a></li>
                <li class="breadcrumb-item active" aria-current="page">Giỏ hàng</li>
            </ol>
        </nav>

        <!-- Page Title -->
        <div class="d-flex align-items-center mb-4">
            <h2 class="mb-0">
                <i class="fas fa-shopping-cart text-success me-2"></i>
                Giỏ hàng của bạn
            </h2>
        </div>

        <!-- Success/Error Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>
                ${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i>
                ${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="row">
            <!-- Cart Items -->
            <div class="col-lg-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">Sản phẩm trong giỏ</h5>
                    </div>
                    <div class="card-body p-0">
                        
                        <!-- Check if cart is empty -->
                        <c:choose>
                            <c:when test="${empty cart}">
                                <!-- Empty Cart -->
                                <div class="text-center py-5">
                                    <i class="fas fa-shopping-cart text-muted" style="font-size: 4rem;"></i>
                                    <h4 class="mt-3 text-muted">Giỏ hàng trống</h4>
                                    <p class="text-muted mb-4">Bạn chưa có sản phẩm nào trong giỏ hàng</p>
                                    <a href="home" class="btn btn-success">
                                        <i class="fas fa-shopping-bag me-2"></i>
                                        Tiếp tục mua sắm
                                    </a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <!-- Cart Items Table -->
                                <form action="cart" method="post" id="cartForm">
                                    
                                    
                                    <div class="table-responsive">
                                        <table class="table table-hover mb-0">
                                            <thead class="table-light">
                                                <tr>
                                                    <th scope="col">Sản phẩm</th>
                                                    <th scope="col" class="text-center">Đơn giá</th>
                                                    <th scope="col" class="text-center">Số lượng</th>
                                                    <th scope="col" class="text-center">Thành tiền</th>
                                                    <th scope="col" class="text-center">Thao tác</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <!-- Dữ liệu giỏ hàng sẽ lấy từ session/database -->
                                                <c:set var="total" value="0"></c:set>
                                                <c:forEach items="${cart}" var="product" >
                                                    <tr class="cart-item" data-product-id="${product.id}">
                                                        <td>
                                                            <div class="d-flex align-items-center">
                                                                <img src="./assets/img/${product.getImage()}" 
                                                                      
                                                                     class="rounded me-3" 
                                                                     style="width: 80px; height: 80px; object-fit: cover;">
                                                                <div>
                                                                    <h6 class="mb-1">${product.name}</h6>
                                                                    
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td class="text-center align-middle">
                                                            <h6 class="mb-1">${product.price}</h6>
                                                        </td>
                                                        <td class="text-center align-middle">
                                                            <div class="input-group" style="width: 120px; margin: 0 auto;">
                                                                <input type="hidden" name="id_product" value="${product.id}">
                                                                <input type="number" class="form-control form-control-sm text-center" 
                                                                       name="quantity" 
                                                                       value="${product.quantity}" 
                                                                       min="1" max="99"
                                                                       value="">
                                                            </div>
                                                        </td>
                                                        <td class="text-center align-middle">
                                                            <strong class="text-primary subtotal">
                                                                <fmt:formatNumber value="${product.price * product.quantity}" type="currency" currencySymbol="₫"/>
                                                            </strong>
                                                        </td>
                                                        <td class="text-center align-middle">
                                                            <button type="submit" class="btn btn-outline-danger btn-sm" 
                                                                    name="action"
                                                                    value="delete"
                                                                    title="Xóa sản phẩm">
                                                                <i class="fas fa-trash"></i>
                                                            </button>
                                                        </td>
                                                    </tr>
                                                    <c:set var="total" value="${total + product.quantity*product.price}"></c:set>

                                                </c:forEach>
                                                

                                            </tbody>
                                        </table>
                                    </div>
                                    
                                    <!-- Cart Actions -->
                                    <div class="card-footer bg-light">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <a href="cart?clear=OK" class="btn btn-outline-secondary" >
                                                    <i class="fas fa-trash me-2"></i>
                                                    Xóa tất cả
                                                </a>
                                                <a href="home" class="btn btn-success ms-2">
                                                    <i class="fas fa-shopping-bag me-2"></i>
                                                    Tiếp tục mua sắm
                                                </a>
                                            </div>
                                            <div class="col-md-6 text-end">
                                                <button type="submit" class="btn btn-primary" name="action" value="update">
                                                    <i class="fas fa-sync me-2"></i>
                                                    Cập nhật giỏ hàng
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>

            <!-- Order Summary -->
            <div class="col-lg-4">
                <!-- Cart Summary -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">
                            <i class="fas fa-receipt me-2"></i>
                            Tổng quan đơn hàng
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Tạm tính:</span>
                            <span class="subtotal-amount">
                                ${total}₫
                            </span>
                        </div>
                        
                        <div class="d-flex justify-content-between mb-2">
                            <span>Phí vận chuyển:</span>
                            <span class="shipping-fee">
                                <c:choose>
                                    <c:when test="${not empty shippingFee}">
                                        <fmt:formatNumber value="${shippingFee}" type="currency" currencySymbol="₫"/>
                                    </c:when>
                                    <c:otherwise>30.000₫</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        
                        <!-- Discount if applicable -->
      
                        
                        <hr>
                        
                        <div class="d-flex justify-content-between mb-3">
                            <strong>Tổng cộng:</strong>
                            <strong class="text-primary total-amount">
                                $${total+30000}₫
                            </strong>
                        </div>
                        
                        <!-- Proceed to Checkout -->
                        <c:choose>
                            <c:when test="${not empty cart}">
                                <a href="cart?clear=OK" class="btn btn-success w-100 mb-2">
                                    <i class="fas fa-credit-card me-2"></i>
                                    Tiến hành thanh toán
                                </a>
                            </c:when>
                            <c:otherwise>
                                <button class="btn btn-success w-100 mb-2" disabled>
                                    <i class="fas fa-credit-card me-2"></i>
                                    Tiến hành thanh toán
                                </button>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

            </div>
        </div>

        <!-- Related Products -->
        <c:if test="${not empty relatedProducts}">
            <div class="row mt-5">
                <div class="col-12">
                    <h4 class="mb-4">
                        <i class="fas fa-heart text-danger me-2"></i>
                        Sản phẩm gợi ý
                    </h4>
                    
                    <div class="row">
                        <c:forEach var="product" items="${relatedProducts}" varStatus="status">
                            <c:if test="${status.index < 4}">
                                <div class="col-lg-3 col-md-6 mb-4">
                                    <div class="card h-100 product-card">
                                        <div class="card-img-top position-relative overflow-hidden">
                                            <img src="${product.imageUrl}" alt="${product.name}" 
                                                 class="img-fluid product-image">
                                            <c:if test="${product.salePrice > 0}">
                                                <span class="badge bg-danger position-absolute top-0 end-0 m-2">
                                                    Sale
                                                </span>
                                            </c:if>
                                        </div>
                                        <div class="card-body d-flex flex-column">
                                            <h6 class="card-title">${product.name}</h6>
                                            <p class="card-text text-muted small flex-grow-1">
                                                ${product.shortDescription}
                                            </p>
                                            <div class="price-section mb-2">
                                                <c:choose>
                                                    <c:when test="${product.salePrice > 0}">
                                                        <span class="text-decoration-line-through text-muted small me-2">
                                                            <fmt:formatNumber value="${product.originalPrice}" type="currency" currencySymbol="₫"/>
                                                        </span>
                                                        <strong class="text-danger">
                                                            <fmt:formatNumber value="${product.salePrice}" type="currency" currencySymbol="₫"/>
                                                        </strong>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <strong class="text-success">
                                                            <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"/>
                                                        </strong>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="d-grid">
                                                <button class="btn btn-outline-success btn-sm" 
                                                        onclick="addToCart(${product.id})">
                                                    <i class="fas fa-cart-plus me-1"></i>
                                                    Thêm vào giỏ
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </c:if>
    </div>
</main> 