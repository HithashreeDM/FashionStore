<%@ include file="partials/header.jsp" %>

<div class="profile-container">
    <aside class="profile-sidebar">
        <ul>
            <li><a href="${pageContext.request.contextPath}/profile">My Profile</a></li>
            <li><a href="${pageContext.request.contextPath}/orders" class="active">My Orders</a></li>
        </ul>
    </aside>
    <main class="profile-content">
        <h2>My Orders</h2>
        <c:choose>
            <c:when test="${empty orders}">
                <p>You have not placed any orders yet.</p>
            </c:when>
            <c:otherwise>
                <table class="orders-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Date</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td>#${order.id}</td>
                                <td>${order.createdAt}</td>
                                <td>&#8377;${order.totalAmount}</td>
                                <td><span class="status ${order.status.toLowerCase()}">${order.status}</span></td>
                                <td><a href="${pageContext.request.contextPath}/order-details?id=${order.id}" class="btn-small">View</a></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </main>
</div>

<%@ include file="partials/footer.jsp" %>
