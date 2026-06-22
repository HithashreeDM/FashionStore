<%@ include file="partials/header.jsp" %>

<div class="cart-container">
    <h2>Your Shopping Cart</h2>
    
    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="empty-cart">
                <p>Your cart is empty.</p>
                <a href="${pageContext.request.contextPath}/products" class="btn-primary">Continue Shopping</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-content">
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Size</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${cartItems}">
                            <tr>
                                <td>
                                    <div class="cart-product">
                                        <img src="${pageContext.request.contextPath}/${item.product.imageUrl}" alt="${item.product.name}">
                                        <span>${item.product.name}</span>
                                    </div>
                                </td>
                                <td>${item.variant.size}</td>
                                <td>&#8377;${item.product.price}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/update-cart" method="POST" class="update-cart-form">
                                        <input type="hidden" name="cartItemId" value="${item.id}">
                                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="10" onchange="this.form.submit()">
                                    </form>
                                </td>
                                <td>&#8377;${item.product.price * item.quantity}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/remove-cart-item" method="POST">
                                        <input type="hidden" name="cartItemId" value="${item.id}">
                                        <button type="submit" class="btn-remove">❌</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <div class="cart-summary">
                    <h3>Cart Summary</h3>
                    <p class="total">Total: &#8377;${cartTotal}</p>
                    <a href="${pageContext.request.contextPath}/checkout" class="btn-primary btn-large">Proceed to Checkout</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="partials/footer.jsp" %>
