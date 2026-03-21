<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up</title>
</head>
<body>

    <h2>Sign Up</h2>

    <% if (request.getAttribute("error") != null) { %>
        <p style="color:red;">${error}</p>
    <% } %>

    <form action="${pageContext.request.contextPath}/signup" method="post">
        <label>Username:</label><br>
        <input type="text" name="username" /><br><br>

        <label>Password:</label><br>
        <input type="password" name="password" /><br><br>

        <input type="submit" value="Sign Up" />
    </form>

</body>
</html>