<%@ include file="partials/header.jsp" %>

<div class="confirmation-container" style="text-align:center; padding: 100px 20px;">
    <div class="success-icon" style="font-size: 5rem; color: #2ecc71;">✅</div>
    <h2>Thank You for Your Order!</h2>
    <p>Your order has been placed successfully.</p>
    <p style="font-size: 1.2rem; font-weight: bold; margin: 20px 0;">Order ID: #${orderId}</p>
    <a href="${pageContext.request.contextPath}/orders" class="btn-primary">View My Orders</a>
    <a href="${pageContext.request.contextPath}/products" class="btn-secondary">Continue Shopping</a>
</div>

<%@ include file="partials/footer.jsp" %>
