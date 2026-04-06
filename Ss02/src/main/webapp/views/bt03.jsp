<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 06/04/2026
  Time: 8:47 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <style>
        .taskbar {
            background-color: #333;
            overflow: hidden;
        }
        .taskbar a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
        }
        .taskbar a:hover {
            background-color: #111;
        }
    </style>
</head>
<body>
<div class="taskbar">
    <a href = "bt01">BT01</a>
    <a href = "bt02">BT02</a>
    <a href = "bt03">BT03</a>
</div>
<h2>Đăng nhập</h2>

<c:if test="${not empty error}">
    <p style="color:red">${error}</p>
</c:if>

<form action="login" method="post">
    <label>Tên đăng nhập:</label>
    <input type="text" name="username" required/><br/>

    <label>Mật khẩu:</label>
    <input type="password" name="password" required/><br/>

    <button type="submit">Đăng nhập</button>
</form>
</body>
</html>
