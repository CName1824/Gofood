
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<main class="py-5"  style="background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 80vh;">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-5 col-md-7">
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-success text-white text-center py-4">
                        <h3 class="mb-0">
                            <i class="fas fa-sign-in-alt me-2"></i>
                            Đăng nhập
                        </h3>
                        <p class="mb-0 mt-2 opacity-75">Chào mừng bạn trở lại!</p>
                    </div>
                    <div class="card-body p-5">
                        <!-- Error/Success Messages -->
                          

                        <!-- Login Form -->
                        <form action="" method="post" id="loginForm">
                            
                            <div class="mb-4">
                                <div class="link-danger">${error_login}</div>
                                <label for="emailname" class="form-label">
                                    <i class="fas fa-envelope text-muted me-1"></i>
                                    Email hoặc UserName
                                </label>
                                
                                <input type="text" name="emailname" class="form-control form-control-lg" 
                                       placeholder="Nhập địa chỉ email" required value="${param.email}">
                                
                            </div>

                            <div class="mb-4">
                                <label for="password" class="form-label">
                                    <i class="fas fa-lock text-muted me-1"></i>
                                    Mật khẩu
                                </label>
                                <div class="input-group">
                                    <input type="text" name="password" class="form-control form-control-lg" 
                                           placeholder="Nhập mật khẩu" required>
                                    <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <div class="invalid-feedback">
                                    Vui lòng nhập mật khẩu.
                                </div>
                            </div>

                            <div class="mb-4 d-flex justify-content-between align-items-center">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe" value="true">
                                    <label class="form-check-label" for="rememberMe">
                                        Ghi nhớ đăng nhập
                                    </label>
                                </div>

                            </div>

                            <div class="d-grid mb-4">
                                <button type="submit" class="btn btn-success btn-lg" id="loginBtn">
                                    <i class="fas fa-sign-in-alt me-2"></i>
                                    Đăng nhập
                                </button>
                            </div>
                        </form>

                        <!-- Register Link -->
                        <div class="text-center">
                            <span class="text-muted">Chưa có tài khoản?</span>
                            <a href="register" class="text-success text-decoration-none fw-bold">
                                Đăng ký ngay
                            </a>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</main>