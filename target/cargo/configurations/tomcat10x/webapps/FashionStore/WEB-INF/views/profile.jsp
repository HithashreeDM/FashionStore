<%@ include file="partials/header.jsp" %>

<div class="profile-container">
    <aside class="profile-sidebar">
        <ul>
            <li><a href="${pageContext.request.contextPath}/profile" class="active">My Profile</a></li>
            <li><a href="${pageContext.request.contextPath}/orders">My Orders</a></li>
        </ul>
    </aside>
    <main class="profile-content">
        <h2>My Profile</h2>
        <div class="profile-details">
            <p><strong>Name:</strong> ${sessionScope.user.name}</p>
            <p><strong>Email:</strong> ${sessionScope.user.email}</p>
            <p><strong>Phone:</strong> ${sessionScope.user.phone}</p>
            <p><strong>Address:</strong> ${sessionScope.user.address}</p>
            <p><strong>City:</strong> ${sessionScope.user.city}</p>
            <p><strong>State:</strong> ${sessionScope.user.state}</p>
            <p><strong>Pincode:</strong> ${sessionScope.user.pincode}</p>
            <p><strong>Country:</strong> ${sessionScope.user.country}</p>
        </div>
    </main>
</div>

<%@ include file="partials/footer.jsp" %>
