<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Summary</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="card">
        <h1>User Summary</h1>
        <table>
            <tr>
                <th>Username</th>
                <td>${username}</td>
            </tr>
        </table>
        <a class="back-link" href="${pageContext.request.contextPath}/signup">Back to Sign Up</a>
    </div>
</body>
</html>