<%@ include file="partials/header.jsp" %>

<div class="order-details-container" style="padding: 40px 10%; min-height: 60vh;">
    <a href="${pageContext.request.contextPath}/orders" class="back-link">← Back to Orders</a>
    <h2>Order Details (#${order.id})</h2>
    
    <div class="order-info-grid">
        <div class="order-info-box">
            <h3>Delivery Information</h3>
            <p><strong>Name:</strong> ${order.deliveryName}</p>
            <p><strong>Phone:</strong> ${order.deliveryPhone}</p>
            <p><strong>Address:</strong> ${order.deliveryAddress}</p>
        </div>
        <div class="order-info-box">
            <h3>Order Summary</h3>
            <p><strong>Date:</strong> ${order.createdAt}</p>
            <p><strong>Status:</strong> <span class="status ${order.status.toLowerCase()}">${order.status}</span></p>
            <p><strong>Total Amount:</strong> &#8377;${order.totalAmount}</p>
        </div>
    </div>

    <h3 style="margin-top:30px;">Items Ordered</h3>
    <table class="cart-table">
        <thead>
            <tr>
                <th>Product</th>
                <th>Size</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Subtotal</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${order.items}">
                <tr>
                    <td>
                        <div class="cart-product">
                            <img src="${ctx}/${item.product.imageUrl}" alt="${item.product.name}" style="width:50px; border-radius:4px; margin-right:10px;">
                            <span>${item.product.name}</span>
                        </div>
                    </td>
                    <td>${item.variant.size}</td>
                    <td>&#8377;${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>&#8377;${item.price * item.quantity}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<%@ include file="partials/footer.jsp" %>
