<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/partials/header.jsp" />

<!-- Hero Section -->
<section class="hero">
    <div class="container hero-content">
        <h1 class="text-4xl font-bold tracking-tighter md:text-5xl lg:text-7xl">
            <span class="aurora-text">Fashion Store</span>
        </h1>
        <p>Explore the latest trends in fashion and upgrade your wardrobe with our premium collection.</p>
        <a href="${ctx}/products" class="btn btn-primary">Shop Now</a>
    </div>
</section>

<!-- Categories Section -->
<section class="categories container section">
    <h2 class="section-title">Shop by Category</h2>
    <div class="category-grid">
        <c:forEach var="category" items="${categories}">
            <div class="category-card">
                <h3>${category.name}</h3>
                <p>${category.description}</p>
                <a href="${ctx}/products?category=${category.id}" class="btn btn-outline">Explore</a>
            </div>
        </c:forEach>
    </div>
</section>

<!-- Featured Products Section -->
<section class="featured-products container section bg-light">
    <h2 class="section-title">Featured Products</h2>
    <div class="product-grid">
        <c:forEach var="product" items="${featuredProducts}">
            <div class="product-card">
                <div class="product-image">
                    <!-- If no image, show placeholder -->
                    <c:choose>
                        <c:when test="${not empty product.imageUrl}">
                            <img src="${ctx}/${product.imageUrl}" alt="${product.name}">
                        </c:when>
                        <c:otherwise>
                            <div class="img-placeholder"><i class='bx bx-image-alt'></i></div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="product-info">
                    <h3 class="product-title">${product.name}</h3>
                    <p class="product-price">₹${product.price}</p>
                    <a href="${ctx}/product-details?id=${product.id}" class="btn btn-primary btn-block">View Details</a>
                </div>
            </div>
        </c:forEach>
    </div>
</section>

<jsp:include page="/WEB-INF/views/partials/footer.jsp" />
