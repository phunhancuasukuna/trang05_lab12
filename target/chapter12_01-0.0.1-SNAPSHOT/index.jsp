<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setCharacterEncoding("UTF-8");
%>
<c:if test="${sqlStatement == null}">
    <c:set var="sqlStatement" value="SELECT * FROM users" />
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SQL Gateway</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<div class="container">
    <header>
        <h1>The SQL Gateway</h1>
        <p>Nhập câu lệnh SQL của bạn và nhấn <b>Execute</b> để chạy.</p>
    </header>

    <section class="card">
        <h2>SQL Statement</h2>
        <form action="sqlGateway" method="post">
            <textarea name="sqlStatement" placeholder="Nhập SQL tại đây...">${sqlStatement}</textarea>
            <button type="submit">▶ Execute</button>
        </form>
    </section>

    <section class="card">
        <h2>SQL Result</h2>
        <div class="sql-result">
            ${sqlResult}
        </div>
    </section>
</div>

<footer>
    <p>© 2025 SQL Gateway Demo By Lê Đăng Khoa</p>
</footer>

</body>
</html>
