<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 06/04/2026
  Time: 8:20 CH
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
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h2 {
            color: #333;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 15px;
        }
        th, td {
            border: 1px solid #555;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #ddd;
        }
        </style>
    </head>
    <body>
    <div class="taskbar">
    <a href = "bt01">BT01</a>
    <a href = "bt02">BT02</a>
    <a href = "bt03">BT03</a>
</div>
    <h2>Bảng phân tích lỗi JSP</h2>

    <table>
        <tr>
            <th>#</th>
            <th>Vị trí (dòng/thành phần)</th>
            <th>Loại vấn đề</th>
            <th>Mô tả chi tiết hậu quả</th>
        </tr>
        <tr>
            <td>1</td>
            <td>&lt;%! private int requestCounter = 0; %&gt;</td>
            <td>Race Condition / Thread Safety</td>
            <td>Biến khai báo ở mức servlet, dùng chung cho mọi request → nhiều user truy cập đồng thời sẽ gây sai lệch dữ liệu, không thread-safe.</td>
        </tr>
        <tr>
            <td>2</td>
            <td>&lt;td&gt;&lt;%= sv.getScore()%&gt;;&lt;/td&gt;</td>
            <td>Syntax / Output Error</td>
            <td>Dư dấu ; → hiển thị sai dữ liệu (ví dụ: 92;) gây lỗi giao diện, làm người dùng khó hiểu.</td>
        </tr>
        <tr>
            <td>3</td>
            <td>Toàn bộ block &lt;% for (...) { ... } %&gt;</td>
            <td>Logic trong View (MVC violation)</td>
            <td>Xử lý logic (xếp loại) ngay trong JSP → vi phạm nguyên tắc MVC, khó bảo trì, khó test, làm View không còn “ngốc nghếch”.</td>
        </tr>
        <tr>
            <td>4</td>
            <td>&lt;%@ page import="..." %&gt;</td>
            <td>Tight Coupling</td>
            <td>JSP phụ thuộc trực tiếp vào class Java → giảm tính linh hoạt, khó tái sử dụng, làm View gắn chặt với tầng Model.</td>
        </tr>
    </table>

<h2>Danh sách điểm sinh viên</h2>

<table border="1">
    <tr>
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
    </tr>
    <%-- Vòng lặp hiển thị danh sách sinh viên --%>
    <c:forEach var="s" items="${students}" varStatus="status">
        <tr>
            <td>${status.index + 1}</td>
            <td><c:out value="${s.name}" /></td>
            <td>${s.score}</td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
