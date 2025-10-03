<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
</head>
<body>
<div class="container" style="display:flex; align-items:center; justify-content:center; min-height: calc(100vh - 64px);">
  <div class="card" style="max-width:420px; width:100%;">
    <h2 class="card-title" style="font-size:22px;">Welcome back</h2>
    <c:if test="${not empty error}">
        <div class="alert alert-danger" role="alert">${error}</div>
    </c:if>
    <form method="post" action="/login">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" />
        <label for="password">Password</label>
        <input type="password" id="password" name="password" />
        <div style="margin-top:12px; display:flex; gap:8px;">
            <button type="submit" class="btn btn-primary">Login</button>
            <a class="btn btn-outline-primary" href="/signup">Sign up</a>
        </div>
        
    </form>
  </div>
</div>
</body>
</html>


