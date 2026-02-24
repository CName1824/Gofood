<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Top Bar -->
<div class="top-bar">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <span><i class="fas fa-phone"></i> Hotline: 1900-1234 | <i class="fas fa-envelope"></i> info@gofood.vn</span>
            </div>
            <div class="col-md-6 text-end">
                
                    <c:if test="${user != null}">
                        <span>Xin chào, ${user.getName()}!</span>
                                 
                        <a href="./views/logout.jsp" class="ms-2 text-decoration-none">Đăng xuất</a>
                    </c:if>
                    <c:if test="${user == null}">
                        <a href="login" class="text-decoration-none">Đăng nhập</a> | 
                        <a href="register" class="text-decoration-none">Đăng ký</a>
                    </c:if>
                
            </div>
        </div>
    </div>
</div>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand d-flex align-items-center" href="home">
            <i class="fas fa-utensils me-2 fs-3"></i>
            <img src="assets/img/logo.png" width="207" height="59"/>
        </a>  

        <!-- Toggle button (mobile) -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navigation Menu -->
        <div class="collapse navbar-collapse" id="navbarNav">

            <!-- 🔎 Form tìm kiếm -->
            <form action="search" method="get" class="d-flex mx-auto" style="max-width: 720px; width: 100%;">
                <input type="text" 
                       class="form-control me-2" 
                       name="txt" 
                       placeholder="Tìm kiếm sản phẩm..." 
                       value="${param.txt}">
                <input type="hidden" name="type" value="product">
                <button type="submit" class="btn btn-success" style="width: 150px;">
                    <i class="fas fa-search"></i>
                    Tìm kiếm
                </button>
            </form>

            <!-- Menu bên phải -->
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item">
                    <a class="nav-link" href="cart">
                        <div class="nav-cart-icon">
                            Giỏ hàng <i class="fas fa-shopping-cart"></i>
                            <c:if test="${cart != null}">
                                <span class="badge bg-success">${cart.size()}</span>
                            </c:if>
                        </div>
                    </a>
                </li>

                <c:if test="${user != null}">                   
                    <li class="nav-item">
                        <a class="nav-link" href="profile.jsp">
                            <i class="fas fa-user"></i> Tài khoản
                        </a>
                    </li>
                </c:if>
                
                <c:if test="${user == null}">
                    <li class="nav-item">
                        <a class="nav-link btn btn-outline-success px-3" href="login">
                            <i class="fas fa-sign-in-alt"></i> Đăng nhập
                        </a>
                    </li>
                </c:if>
                   
            </ul>
        </div>
    </div>
</nav>        


