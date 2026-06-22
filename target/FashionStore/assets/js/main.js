// src/main/webapp/assets/js/main.js

function validateLogin() {
    const email = document.getElementById('email').value;
    const password = document.getElementById('password').value;
    if (!email || !password) { alert("Please fill in all required fields."); return false; }
    return true;
}

function validateRegister() {
    const password = document.getElementById('password').value;
    const phone = document.getElementById('phone').value;
    if (password.length < 6) { alert("Password must be at least 6 characters long."); return false; }
    const phoneRegex = /^[0-9]{10}$/;
    if (!phoneRegex.test(phone)) { alert("Please enter a valid 10-digit phone number."); return false; }
    return true;
}

// ============================================
// Quick View Modal
// ============================================
function openQuickView(productId, name, price, description, imageUrl) {
    const modal = document.getElementById('quickViewModal');
    document.getElementById('qvImage').src = imageUrl;
    document.getElementById('qvImage').alt = name;
    document.getElementById('qvName').textContent = name;
    document.getElementById('qvPrice').textContent = '\u20B9' + parseFloat(price).toFixed(2);
    document.getElementById('qvDescription').textContent = description;
    document.getElementById('qvQuantity').value = 1;

    // Build size options from the product card's size tags
    const card = document.querySelector('.product-card[data-product-id="' + productId + '"]');
    const sizesContainer = document.getElementById('qvSizes');
    sizesContainer.innerHTML = '<label style="font-weight:600;width:100%;margin-bottom:4px;">Select Size:</label>';

    if (card) {
        const sizeTags = card.querySelectorAll('.size-tag');
        // We need variant IDs - get them from data attributes or generate based on pattern
        // For now, we'll link to the product details page for actual cart functionality
        sizeTags.forEach(function(tag, index) {
            const size = tag.textContent.trim();
            const id = 'qv-size-' + productId + '-' + index;
            sizesContainer.innerHTML +=
                '<input type="radio" name="variantId" id="' + id + '" value="" class="qv-size-option" ' + (index === 0 ? 'required' : '') + '>' +
                '<label for="' + id + '" class="qv-size-label">' + size + '</label>';
        });
    }

    // Update form action to redirect to product details for proper variant selection
    const form = document.getElementById('qvForm');
    if (form) {
        form.action = form.action.replace('/add-to-cart', '/product-details?id=' + productId);
        form.method = 'GET';
        // Remove name attributes to avoid sending empty values
        form.querySelectorAll('.qv-size-option').forEach(function(input) {
            input.removeAttribute('name');
        });
    }

    modal.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeQuickView(event) {
    if (event) event.stopPropagation();
    const modal = document.getElementById('quickViewModal');
    if (modal) {
        modal.classList.remove('active');
        document.body.style.overflow = '';
    }
}

// Close modal on Escape key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') closeQuickView(e);
});

// ============================================
// Quantity Controls
// ============================================
function changeQty(delta) {
    const input = document.getElementById('qvQuantity');
    if (!input) return;
    let val = parseInt(input.value) + delta;
    if (val < 1) val = 1;
    if (val > 10) val = 10;
    input.value = val;
}

// ============================================
// Wishlist Toggle
// ============================================
function toggleWishlist(btn, event) {
    event.stopPropagation();
    event.preventDefault();
    btn.classList.toggle('active');
    if (btn.classList.contains('active')) {
        showToast("Added to Wishlist! ❤️", "success");
    } else {
        showToast("Removed from Wishlist.", "info");
    }
}

// ============================================
// Toast Notification System
// ============================================
function showToast(message, type = 'success') {
    let container = document.getElementById('toast-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        document.body.appendChild(container);
    }
    
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.innerHTML = `
        <span class="toast-message">${message}</span>
        <span class="toast-close">&times;</span>
    `;
    
    container.appendChild(toast);
    
    // Trigger entrance transition
    setTimeout(() => {
        toast.classList.add('visible');
    }, 10);
    
    // Auto-remove after 3.5 seconds
    const timer = setTimeout(() => {
        hideToast(toast);
    }, 3500);
    
    toast.querySelector('.toast-close').addEventListener('click', () => {
        clearTimeout(timer);
        hideToast(toast);
    });
}

function hideToast(toast) {
    toast.classList.remove('visible');
    toast.classList.add('leaving');
    toast.addEventListener('transitionend', () => {
        toast.remove();
    });
}

// ============================================
// Initialization
// ============================================
document.addEventListener("DOMContentLoaded", function() {
    console.log("Fashion Store UI initialized.");

    // Glassmorphic Navbar on Scroll
    const navbar = document.querySelector('.navbar');
    if (navbar) {
        window.addEventListener('scroll', function() {
            if (window.scrollY > 40) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
    }

    // Scroll-to-Top Button
    const scrollToTopBtn = document.getElementById('scrollToTop');
    if (scrollToTopBtn) {
        window.addEventListener('scroll', function() {
            if (window.scrollY > 300) {
                scrollToTopBtn.classList.add('visible');
            } else {
                scrollToTopBtn.classList.remove('visible');
            }
        });
        scrollToTopBtn.addEventListener('click', function() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });
    }

    // Gen Z Custom Cursor Follower Logic
    const cursorDot = document.querySelector(".cursor-dot");
    const cursorOutline = document.querySelector(".cursor-outline");

    if (cursorDot && cursorOutline) {
        window.addEventListener("mousemove", function(e) {
            const posX = e.clientX;
            const posY = e.clientY;
            
            // Move cursor dot instantly
            cursorDot.style.left = `${posX}px`;
            cursorDot.style.top = `${posY}px`;
            
            // Smooth cursor outline drift
            cursorOutline.animate({
                left: `${posX}px`,
                top: `${posY}px`
            }, { duration: 240, fill: "forwards" });
        });

        // Event delegation to capture hovers on interactive links/buttons
        document.body.addEventListener("mouseover", function(e) {
            if (e.target.closest("a, button, select, input, .product-card, .category-card, .wishlist-btn")) {
                document.body.classList.add("cursor-active");
            }
        });

        document.body.addEventListener("mouseout", function(e) {
            if (e.target.closest("a, button, select, input, .product-card, .category-card, .wishlist-btn")) {
                document.body.classList.remove("cursor-active");
            }
        });
    }

    // Lazy load images with IntersectionObserver
    if ('IntersectionObserver' in window) {
        const imgObserver = new IntersectionObserver(function(entries) {
            entries.forEach(function(entry) {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    if (img.dataset.src) {
                        img.src = img.dataset.src;
                        img.removeAttribute('data-src');
                    }
                    imgObserver.unobserve(img);
                }
            });
        });
        document.querySelectorAll('img[data-src]').forEach(function(img) {
            imgObserver.observe(img);
        });
    }
});
