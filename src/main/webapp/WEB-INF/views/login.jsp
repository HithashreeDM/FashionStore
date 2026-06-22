<%@ include file="partials/header.jsp" %>

<div class="auth-container">
    <div class="magic-card">
        <div class="magic-card-inner auth-card">
            <h2>Login to Your Account</h2>
            <c:if test="${not empty param.msg and param.msg == 'registered'}">
                <div class="alert alert-success">Registration successful! Please login.</div>
            </c:if>
            <c:if test="${not empty param.msg and param.msg == 'loggedout'}">
                <div class="alert alert-success">You have been logged out successfully.</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="POST" class="auth-form" onsubmit="return validateLogin()">
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" id="email" required placeholder="name@example.com">
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <button type="submit" class="btn-primary btn-full">Login</button>
            </form>
            <p class="auth-switch">Don't have an account? <a href="${pageContext.request.contextPath}/register">Sign up</a></p>
        </div>
    </div>
</div>


<%@ include file="partials/footer.jsp" %>
