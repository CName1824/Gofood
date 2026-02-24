<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Hero Carousel Slider -->
<div id="heroCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel">
    <!-- Indicators -->
    <div class="carousel-indicators">
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
    </div>

    <!-- Carousel Items -->
    <div class="carousel-inner">       
        <div class="carousel-item active">
            <div class="slider-image-container">
                        <img src="assets/img/banner1.png" 
                             class="d-block w-100" alt="Banner 1" style="height: 500px; object-fit: cover;">
                        <div class="slider-overlay"></div>
                    </div>
                    <div class="carousel-caption d-none d-md-block">
                        <div class="container">
                            <div class="row">
                                <div class="col-lg-8">
                                    <h1 class="display-4 fw-bold mb-3">Thực phẩm nhập khẩu cao cấp</h1>
                                    <p class="lead mb-4">Khám phá bộ sưu tập thực phẩm nhập khẩu từ các nước có nền nông nghiệp phát triển nhất thế giới.</p>
                                    <a href="shoplist.jsp" class="btn btn-success btn-lg px-5">Mua ngay</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="carousel-item">
                    <div class="slider-image-container">
                        <img src="assets/img/banner2.jpg" 
                             class="d-block w-100" alt="Banner 2" style="height: 500px; object-fit: cover;">
                        <div class="slider-overlay"></div>
                    </div>
                    <div class="carousel-caption d-none d-md-block">
                        <div class="container">
                            <div class="row">
                                <div class="col-lg-8">
                                    <h1 class="display-4 fw-bold mb-3">Giảm giá đặc biệt</h1>
                                    <p class="lead mb-4">Giảm giá lên đến 50% cho tất cả sản phẩm thực phẩm nhập khẩu. Cơ hội không thể bỏ lỡ!</p>
                                    <a href="shoplist.jsp?sale=true" class="btn btn-danger btn-lg px-5">Xem ưu đãi</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="carousel-item">
                    <div class="slider-image-container">
                        <img src="assets/img/banner3.webp" 
                             class="d-block w-100" alt="Banner 3" style="height: 500px; object-fit: cover;">
                        <div class="slider-overlay"></div>
                    </div>
                    <div class="carousel-caption d-none d-md-block">
                        <div class="container">
                            <div class="row">
                                <div class="col-lg-8">
                                    <h1 class="display-4 fw-bold mb-3">Miễn phí vận chuyển</h1>
                                    <p class="lead mb-4">Miễn phí giao hàng toàn quốc cho đơn hàng từ 500.000đ. Nhanh chóng và an toàn.</p>
                                    <a href="shoplist.jsp" class="btn btn-warning btn-lg px-5">Đặt hàng ngay</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
    </div>

    <!-- Navigation Controls -->
    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>

