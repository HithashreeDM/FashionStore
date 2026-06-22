<%@ include file="partials/header.jsp" %>

<div class="auth-container">
    <div class="auth-card register-card">
        <h2>Create an Account</h2>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="POST" class="auth-form" onsubmit="return validateRegister()">
            <div class="form-grid">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" id="name" required>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" id="email" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <div class="form-group">
                    <label>Phone</label>
                    <input type="text" name="phone" id="phone" required>
                </div>
                <div class="form-group full-width">
                    <label>Address</label>
                    <input type="text" name="address" id="address" required>
                </div>
                <div class="form-group">
                    <label>City</label>
                    <input type="text" name="city" id="city" required>
                </div>
                <div class="form-group">
                    <label>State</label>
                    <input type="text" name="state" id="state" required>
                </div>
                <div class="form-group">
                    <label>Pincode</label>
                    <input type="text" name="pincode" id="pincode" required>
                </div>
                <div class="form-group">
                    <label>Country</label>
                    <input type="text" name="country" id="country" required>
                </div>
            </div>
            <button type="submit" class="btn-primary btn-full" style="margin-top: 15px;">Register</button>
        </form>
        <p class="auth-switch">Already have an account? <a href="${pageContext.request.contextPath}/login">Login</a></p>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>
