<%@ include file="partials/header.jsp" %>
<script>
    document.body.classList.add('home-page');
</script>

<section class="hero">
    <!-- Floating Organic Particles Background -->
    <div class="hero-particles">
        <div class="particle shape-1"></div>
        <div class="particle shape-2"></div>
        <div class="particle shape-3"></div>
        <div class="particle shape-4"></div>
        <div class="particle shape-5"></div>
    </div>

    <div class="hero-container-genz">
        <!-- Left Side: Text and Buttons -->
        <div class="hero-left-col">
            <p class="hero-welcome">Welcome to</p>
            <h1 class="hero-main-title">FASHION<br>STORE</h1>
            <p class="hero-subtitle">EXPRESS YOUR STYLE <span class="heart-icon">🤍</span></p>
            
            <div class="hero-buttons">
                <a href="${pageContext.request.contextPath}/products" class="btn-explore">
                    Explore Collection <span class="arrow">&rarr;</span>
                </a>
            </div>
        </div>
        
        <!-- Right Side: Model Image in Neon Frame -->
        <div class="hero-right-col">
            <div class="model-frame-wrapper">
                <div class="model-glow-bg"></div>
                <div class="model-image-container">
                    <img src="https://images.unsplash.com/photo-1618244972963-dbee1a7edc95?auto=format&fit=crop&q=80&w=600" alt="Fashion Model">
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Shop by Category Section -->
<section class="category-section container section">
    <h2 class="section-title">Shop by Category</h2>
    <div class="category-grid">
        <div class="category-card">
            <div class="category-bg" style="background-image: url('https://images.unsplash.com/photo-1490578474895-699cd4e2cf59?auto=format&fit=crop&q=80&w=600');"></div>
            <div class="category-overlay"></div>
            <div class="category-info">
                <h3>Men</h3>
                <p>Premium Men's Collection</p>
                <a href="${ctx}/products?category=Men" class="btn btn-outline-white">Explore</a>
            </div>
        </div>
        <div class="category-card">
            <div class="category-bg" style="background-image: url('https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&q=80&w=600');"></div>
            <div class="category-overlay"></div>
            <div class="category-info">
                <h3>Women</h3>
                <p>Elegant Women's Collection</p>
                <a href="${ctx}/products?category=Women" class="btn btn-outline-white">Explore</a>
            </div>
        </div>
        <div class="category-card">
            <div class="category-bg" style="background-image: url('https://images.unsplash.com/photo-1514090458221-65bb69cf63e6?auto=format&fit=crop&q=80&w=600');"></div>
            <div class="category-overlay"></div>
            <div class="category-info">
                <h3>Kids</h3>
                <p>Playful Kids' Collection</p>
                <a href="${ctx}/products?category=Kids" class="btn btn-outline-white">Explore</a>
            </div>
        </div>
    </div>
</section>














<%@ include file="partials/footer.jsp" %>

