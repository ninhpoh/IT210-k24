<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 05/04/2026
  Time: 2:30 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Bt03</title>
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
    <a href="home">Home</a>
    <a href = "bt01">BT01</a>
    <a href = "bt02">BT02</a>
    <a href = "bt03">BT03</a>
    <a href = "bt04">BT04</a>
</div>
<div>
    <h2>Bảng so sánh Dependency Injection</h2>
    <table border="1" cellspacing="0" cellpadding="8">
        <tr>
            <th>Tiêu chí</th>
            <th>Constructor Injection</th>
            <th>Field Injection</th>
        </tr>
        <tr>
            <td>Tính rõ ràng</td>
            <td>Bắt buộc có dependency khi khởi tạo</td>
            <td>Tiêm ngầm, ít rõ ràng hơn</td>
        </tr>
        <tr>
            <td>Khả năng kiểm thử</td>
            <td>Dễ mock và test</td>
            <td>Khó test hơn, cần framework hỗ trợ</td>
        </tr>
        <tr>
            <td>Tính bất biến</td>
            <td>Dependency là final, không thay đổi</td>
            <td>Có thể thay đổi trong runtime</td>
        </tr>
        <tr>
            <td>Độ an toàn</td>
            <td>Tránh NullPointerException</td>
            <td>Có nguy cơ null nếu inject chưa kịp</td>
        </tr>
        <tr>
            <td>Độ tiện lợi</td>
            <td>Constructor dài nếu nhiều dependency</td>
            <td>Ngắn gọn, ít code hơn</td>
        </tr>
        <tr>
            <td>Xử lý lỗi mạng (SMS)</td>
            <td>Dễ thay thế bằng fallback trong constructor</td>
            <td>Khó thay thế, phụ thuộc framework</td>
        </tr>
    </table>
</div>

<div>
    <h2>Kết luận & Lựa chọn</h2>
    <p>
        Constructor Injection là giải pháp phù hợp nhất trong bối cảnh này vì:
    </p>
    <ul>
        <li>Đảm bảo NotificationService luôn có dependency hợp lệ.</li>
        <li>Dễ dàng thay thế bằng mock hoặc fallback khi SMS bị đứt kết nối.</li>
        <li>Tăng tính testability và an toàn cho hệ thống.</li>
    </ul>
    <p><strong>Chốt lựa chọn: Constructor Injection để tối ưu Cổng Thông báo Nạp tiền.</strong></p>
</div>

</body>
</html>
