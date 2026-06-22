<%@ include file="partials/header.jsp" %>

<div class="product-details-container">
    <div class="product-image-box">
        <img src="${ctx}/${product.imageUrl}" alt="${product.name}">
    </div>
    <div class="product-info-box">
        <h2>${product.name}</h2>
        <p class="price">&#8377;${product.price}</p>
        <p class="description">${product.description}</p>
        
        <form action="${pageContext.request.contextPath}/add-to-cart" method="POST" class="add-to-cart-form">
            <div class="form-group">
                <label for="variantId">Select Size:</label>
                <select name="variantId" id="variantId" required>
                    <c:forEach var="variant" items="${variants}">
                        <option value="${variant.id}">${variant.size} (Stock: ${variant.stock})</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label for="quantity">Quantity:</label>
                <input type="number" name="quantity" id="quantity" value="1" min="1" max="10" required>
            </div>
            
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <button type="submit" class="btn-primary btn-large">Add to Cart</button>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn-primary btn-large" style="display:inline-block; text-align:center;">Login to Add to Cart</a>
                </c:otherwise>
            </c:choose>
        </form>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>
