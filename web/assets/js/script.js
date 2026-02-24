function addToCart(productId) {
    // AJAX call để thêm sản phẩm vào giỏ hàng
    fetch('cart', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'action=add&productId=' + productId + '&quantity=1'
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Cập nhật số lượng trong giỏ hàng trên header
            updateCartCount(data.cartItemCount);
            
            // Hiển thị thông báo thành công
            showAlert('Đã thêm sản phẩm vào giỏ hàng!', 'success');
        } else {
            showAlert('Có lỗi xảy ra. Vui lòng thử lại!', 'danger');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showAlert('Có lỗi xảy ra. Vui lòng thử lại!', 'danger');
    });
}

function updateCartCount(count) {
    const cartBadge = document.querySelector('.cart-badge');
    if (count > 0) {
        if (cartBadge) {
            cartBadge.textContent = count;
        } else {
            // Tạo badge mới nếu chưa có
            const cartIcon = document.querySelector('.nav-cart-icon');
            if (cartIcon) {
                const badge = document.createElement('span');
                badge.className = 'cart-badge';
                badge.textContent = count;
                cartIcon.appendChild(badge);
            }
        }
    }
}

function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show position-fixed`;
    alertDiv.style.cssText = 'top: 20px; right: 20px; z-index: 9999; max-width: 300px;';
    alertDiv.innerHTML = `
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    `;
    document.body.appendChild(alertDiv);
    
    // Auto remove after 3 seconds
    setTimeout(() => {
        if (alertDiv.parentNode) {
            alertDiv.remove();
        }
    }, 3000);
}
// Back to top functionality
window.addEventListener('scroll', function() {
    const backToTopBtn = document.getElementById('backToTop');
    if (window.pageYOffset > 300) {
        backToTopBtn.style.display = 'block';
    } else {
        backToTopBtn.style.display = 'none';
    }
});

document.getElementById('backToTop').addEventListener('click', function() {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});

// Auto-hide alerts
setTimeout(function() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        if (alert.classList.contains('alert-success') || alert.classList.contains('alert-info')) {
            alert.style.display = 'none';
        }
    });
}, 5000);
// View mode toggle
document.getElementById('gridView').addEventListener('click', function() {
    document.getElementById('productGrid').className = 'row g-4';
    document.getElementById('productContainer').classList.remove('list-view');
    this.classList.add('active');
    document.getElementById('listView').classList.remove('active');
});

document.getElementById('listView').addEventListener('click', function() {
    document.getElementById('productGrid').className = 'row g-3';
    document.getElementById('productContainer').classList.add('list-view');
    this.classList.add('active');
    document.getElementById('gridView').classList.remove('active');
});



// View product details
function viewProduct(productId) {
    window.location.href = 'product-detail.jsp?id=' + productId;
}

// Add to wishlist
function addToWishlist(productId) {
    fetch('wishlist', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'action=add&productId=' + productId
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert('Đã thêm vào danh sách yêu thích!', 'success');
            // Toggle heart icon
            event.target.classList.toggle('far');
            event.target.classList.toggle('fas');
        } else {
            showAlert('Vui lòng đăng nhập để sử dụng tính năng này!', 'warning');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showAlert('Có lỗi xảy ra. Vui lòng thử lại!', 'danger');
    });
}




(function() {
    'use strict';
    const form = document.getElementById('loginForm');
    
    form.addEventListener('submit', function(event) {
        const email = document.getElementById('email');
        const password = document.getElementById('password');
        const loginBtn = document.getElementById('loginBtn');
        
        // Reset validation
        form.classList.remove('was-validated');
        
        if (!email.checkValidity() || !password.checkValidity()) {
            event.preventDefault();
            event.stopPropagation();
            form.classList.add('was-validated');
            return;
        }
        
        // Show loading state
        loginBtn.disabled = true;
        loginBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang đăng nhập...';
        
        // Let form submit normally
    });
})();

// Toggle password visibility
document.getElementById('togglePassword').addEventListener('click', function() {
    const password = document.getElementById('password');
    const icon = this.querySelector('i');
    
    if (password.type === 'password') {
        password.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        password.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
});

// Social login functions (placeholder)
function loginWithGoogle() {
    alert('Tính năng đăng nhập với Google sẽ được triển khai sau!');
}

function loginWithFacebook() {
    alert('Tính năng đăng nhập với Facebook sẽ được triển khai sau!');
}

// Fill demo account for testing
function fillDemoAccount(type) {
    const email = document.getElementById('email');
    const password = document.getElementById('password');
    
    if (type === 'admin') {
        email.value = 'admin@importfood.vn';
        password.value = 'admin123';
    } else {
        email.value = 'customer@example.com';
        password.value = 'customer123';
    }
}

// Check if user is already logged in and redirect
if ('${sessionScope.user}' !== '') {
    window.location.href = 'index.jsp';
}
// Form validation
(function() {
    'use strict';
    const form = document.getElementById('registerForm');
    
    form.addEventListener('submit', function(event) {
        if (!form.checkValidity()) {
            event.preventDefault();
            event.stopPropagation();
        } else {
            // Show loading state
            const registerBtn = document.getElementById('registerBtn');
            registerBtn.disabled = true;
            registerBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang đăng ký...';
        }
        
        form.classList.add('was-validated');
    });
})();

// Password visibility toggle
document.getElementById('togglePassword').addEventListener('click', function() {
    togglePasswordVisibility('password', this);
});

document.getElementById('toggleConfirmPassword').addEventListener('click', function() {
    togglePasswordVisibility('confirmPassword', this);
});

function togglePasswordVisibility(inputId, button) {
    const input = document.getElementById(inputId);
    const icon = button.querySelector('i');
    
    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}

// Password matching validation
document.getElementById('confirmPassword').addEventListener('input', function() {
    const password = document.getElementById('password').value;
    const confirmPassword = this.value;
    
    if (password !== confirmPassword) {
        this.setCustomValidity('Mật khẩu xác nhận không khớp');
    } else {
        this.setCustomValidity('');
    }
});

// Password strength indicator
document.getElementById('password').addEventListener('input', function() {
    const password = this.value;
    const strength = checkPasswordStrength(password);
    
    // Remove existing strength indicator
    const existingIndicator = this.parentNode.parentNode.querySelector('.password-strength');
    if (existingIndicator) {
        existingIndicator.remove();
    }
    
    if (password.length > 0) {
        const strengthDiv = document.createElement('div');
        strengthDiv.className = `password-strength strength-${strength.level}`;
        strengthDiv.textContent = `Độ mạnh mật khẩu: ${strength.text}`;
        this.parentNode.parentNode.appendChild(strengthDiv);
    }
});

function checkPasswordStrength(password) {
    let score = 0;
    
    if (password.length >= 6) score++;
    if (password.length >= 8) score++;
    if (/[a-z]/.test(password)) score++;
    if (/[A-Z]/.test(password)) score++;
    if (/[0-9]/.test(password)) score++;
    if (/[^A-Za-z0-9]/.test(password)) score++;
    
    if (score <= 2) {
        return { level: 'weak', text: 'Yếu' };
    } else if (score <= 4) {
        return { level: 'medium', text: 'Trung bình' };
    } else {
        return { level: 'strong', text: 'Mạnh' };
    }
}

// Phone number formatting
document.getElementById('phone').addEventListener('input', function() {
    let value = this.value.replace(/\D/g, '');
    if (value.length > 11) {
        value = value.substring(0, 11);
    }
    this.value = value;
});

// Email availability check (placeholder)
document.getElementById('email').addEventListener('blur', function() {
    const email = this.value;
    if (email && this.checkValidity()) {
        // Placeholder for email availability check
        // fetch('check-email', { ... })
    }
});

// Check if user is already logged in and redirect
if ('${sessionScope.user}' !== '') {
    window.location.href = 'index.jsp';
}
// Change quantity function
        function changeQuantity(change) {
            const quantityInput = document.getElementById('quantity');
            const currentValue = parseInt(quantityInput.value);
            const maxValue = parseInt(quantityInput.getAttribute('max'));
            const minValue = parseInt(quantityInput.getAttribute('min'));
            
            const newValue = currentValue + change;
            
            if (newValue >= minValue && newValue <= maxValue) {
                quantityInput.value = newValue;
            }
        }

        // Add to wishlist function
        function addToWishlist(productId) {
            // Show success message
            showToast('Đã thêm vào danh sách yêu thích!', 'success');
        }

        // Show toast notification
        function showToast(message, type) {
            // Create toast element
            const toast = document.createElement('div');
            toast.className = `alert alert-${type === 'success' ? 'success' : 'danger'} position-fixed`;
            toast.style.cssText = 'top: 20px; right: 20px; z-index: 9999; min-width: 300px;';
            toast.innerHTML = `
                <i class="fas fa-${type === 'success' ? 'check-circle' : 'exclamation-circle'} me-2"></i>
                ${message}
                <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
            `;
            
            document.body.appendChild(toast);
            
            // Auto remove after 3 seconds
            setTimeout(() => {
                if (toast.parentElement) {
                    toast.remove();
                }
            }, 3000);
        }

        // Form submit handler
        document.getElementById('addToCartForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            
            fetch('cart', {
                method: 'POST',
                body: formData
            })
            .then(response => {
                if (response.ok) {
                    showToast('Đã thêm sản phẩm vào giỏ hàng!', 'success');
                } else {
                    showToast('Có lỗi xảy ra, vui lòng thử lại!', 'error');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                showToast('Có lỗi xảy ra, vui lòng thử lại!', 'error');
            });
        });

        // Auto-update quantity on input change
        document.getElementById('quantity').addEventListener('change', function() {
            const maxValue = parseInt(this.getAttribute('max'));
            const minValue = parseInt(this.getAttribute('min'));
            let currentValue = parseInt(this.value);
            
            if (currentValue > maxValue) {
                this.value = maxValue;
            } else if (currentValue < minValue) {
                this.value = minValue;
            }
        });
        
// Delete confirmation function
        function confirmDelete(type, id, name) {
            document.getElementById('deleteItemName').textContent = name;
            
            // Set up delete action
            document.getElementById('confirmDeleteBtn').onclick = function() {
                // Create form to submit delete request
                var form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/admin/' + type + '/delete';
                
                var idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = 'id';
                idInput.value = id;
                form.appendChild(idInput);
                
                var csrfInput = document.createElement('input');
                csrfInput.type = 'hidden';
                csrfInput.name = '_token';
                csrfInput.value = '${sessionScope.csrfToken}';
                form.appendChild(csrfInput);
                
                document.body.appendChild(form);
                form.submit();
            };
            
            // Show modal
            var deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
            deleteModal.show();
        }

        // Auto-hide alerts after 5 seconds
        document.addEventListener('DOMContentLoaded', function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                setTimeout(function() {
                    var bsAlert = new bootstrap.Alert(alert);
                    if (bsAlert) {
                        bsAlert.close();
                    }
                }, 5000);
            });
        });