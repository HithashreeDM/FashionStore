<%@ include file="partials/header.jsp" %>

<div class="shop-container" style="display: block;">
    <main class="shop-content">
        <div class="collection-header">
            <h2 class="collection-title">
                <c:choose>
                    <c:when test="${not empty selectedCategory}">${selectedCategory} Collection</c:when>
                    <c:when test="${not empty searchQuery}">Search Results for "${searchQuery}"</c:when>
                    <c:otherwise>Our Collection</c:otherwise>
                </c:choose>
            </h2>
            <p class="collection-subtitle">
                <c:choose>
                    <c:when test="${not empty selectedCategory}">Explore our curated ${selectedCategory}'s fashion picks</c:when>
                    <c:when test="${not empty searchQuery}">${products.size()} items found</c:when>
                    <c:otherwise>Discover the latest trends in fashion</c:otherwise>
                </c:choose>
            </p>
        </div>
        
        <c:if test="${empty products}">
            <div class="no-products-box">
                <span class="no-products-icon">🔍</span>
                <p>No products found.</p>
                <a href="${pageContext.request.contextPath}/products" class="btn-secondary">Browse All Products</a>
            </div>
        </c:if>

        <c:if test="${not empty products}">
            <div class="shop-filters">
                <div class="sort-control">
                    <label for="priceSort">Sort by Price:</label>
                    <div class="select-wrapper">
                        <select id="priceSort" onchange="applySort(this.value)">
                            <option value="" ${empty currentSort ? 'selected' : ''}>Default Sorting</option>
                            <option value="low" ${currentSort == 'low' ? 'selected' : ''}>Price: Low to High</option>
                            <option value="high" ${currentSort == 'high' ? 'selected' : ''}>Price: High to Low</option>
                        </select>
                    </div>
                </div>
            </div>
        </c:if>


        <div class="product-grid">
            <c:forEach var="product" items="${products}">
                <div class="product-card" data-product-id="${product.id}">
                    <div class="product-image-wrapper">
                        <img src="${ctx}/${product.imageUrl}" 
                             alt="${product.name}" loading="lazy">
                        <div class="product-badge">NEW</div>
                        <button class="wishlist-btn" title="Add to Wishlist" onclick="toggleWishlist(this, event)">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/>
                            </svg>
                        </button>
                        <div class="product-overlay">
                            <button class="overlay-btn btn-quick-view" 
                                    onclick="openQuickView(${product.id}, '${fn:replace(product.name, "'", "\\'")}', '${product.price}', '${fn:replace(product.description, "'", "\\'")}', '${ctx}/${product.imageUrl}')">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
                                </svg>
                                Quick View
                            </button>
                            <a href="${pageContext.request.contextPath}/product-details?id=${product.id}" class="overlay-btn btn-view-details">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><line x1="3" y1="9" x2="21" y2="9"/><line x1="9" y1="21" x2="9" y2="9"/>
                                </svg>
                                View Details
                            </a>
                        </div>
                    </div>
                    <div class="product-info">
                        <h3 class="product-name">${product.name}</h3>
                        <p class="product-desc">${product.description}</p>
                        <div class="product-price-row">
                            <span class="price">&#8377;${product.price}</span>
                        </div>
                        <div class="product-sizes">
                            <c:if test="${not empty variantsMap[product.id]}">
                                <c:forEach var="variant" items="${variantsMap[product.id]}">
                                    <span class="size-tag">${variant.size}</span>
                                </c:forEach>
                            </c:if>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </main>
</div>

<!-- Quick View Modal -->
<div id="quickViewModal" class="qv-modal-overlay" onclick="closeQuickView(event)">
    <div class="qv-modal" onclick="event.stopPropagation()">
        <button class="qv-close" onclick="closeQuickView(event)">&times;</button>
        <div class="qv-content">
            <div class="qv-image-box">
                <img id="qvImage" src="" alt="Product">
            </div>
            <div class="qv-info-box">
                <h2 id="qvName"></h2>
                <p id="qvPrice" class="qv-price"></p>
                <p id="qvDescription" class="qv-description"></p>
                
                <form id="qvForm" action="${pageContext.request.contextPath}/add-to-cart" method="POST" class="qv-form">
                    <div class="qv-sizes" id="qvSizes">
                        <!-- Sizes populated by JS -->
                    </div>
                    <div class="qv-quantity">
                        <label for="qvQuantity">Quantity:</label>
                        <div class="qty-controls">
                            <button type="button" class="qty-btn" onclick="changeQty(-1)">−</button>
                            <input type="number" name="quantity" id="qvQuantity" value="1" min="1" max="10">
                            <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
                        </div>
                    </div>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <button type="submit" class="btn-add-to-cart">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
                                    <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>
                                </svg>
                                Add to Cart
                            </button>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/login" class="btn-add-to-cart" style="text-align:center;">
                                Login to Add to Cart
                            </a>
                        </c:otherwise>
                    </c:choose>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>

<script>
function applySort(sortVal) {
    const urlParams = new URLSearchParams(window.location.search);
    if (sortVal) {
        urlParams.set('sort', sortVal);
    } else {
        urlParams.delete('sort');
    }
    window.location.search = urlParams.toString();
}
</script>

