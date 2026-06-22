<%@ include file="partials/header.jsp" %>

<div class="checkout-container">
    <h2>Checkout</h2>
    <c:if test="${not empty param.error}">
        <div class="alert alert-error">Order placement failed. Please try again.</div>
    </c:if>
    
    <div class="checkout-grid">
        <div class="checkout-form-box">
            <h3>Delivery Details</h3>
            <form action="${pageContext.request.contextPath}/place-order" method="POST" class="auth-form">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="${sessionScope.user.name}" required>
                </div>
                <div class="form-group">
                    <label>Phone</label>
                    <input type="text" name="phone" value="${sessionScope.user.phone}" required>
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="address" value="${sessionScope.user.address}" required>
                </div>
                <div class="form-group">
                    <label>City</label>
                    <input type="text" name="city" value="${sessionScope.user.city}" required>
                </div>
                <div class="form-group">
                    <label>State</label>
                    <input type="text" name="state" value="${sessionScope.user.state}" required>
                </div>
                <div class="form-group">
                    <label>Pincode</label>
                    <input type="text" name="pincode" value="${sessionScope.user.pincode}" required>
                </div>
                <div class="form-group">
                    <label>Country</label>
                    <input type="text" name="country" value="${sessionScope.user.country}" required>
                </div>
                <button type="submit" class="btn-primary btn-full" style="margin-top: 15px;">Place Order (Cash on Delivery)</button>
            </form>
        </div>
        
        <div class="checkout-summary-box">
            <h3>Order Summary</h3>
            <div class="summary-items">
                <c:forEach var="item" items="${cartItems}">
                    <div class="summary-item">
                        <span>${item.product.name} (x${item.quantity}) - Size: ${item.variant.size}</span>
                        <span>&#8377;${item.product.price * item.quantity}</span>
                    </div>
                </c:forEach>
            </div>
            <div class="summary-total">
                <strong>Total Amount:</strong>
                <strong>&#8377;${cartTotal}</strong>
            </div>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>
