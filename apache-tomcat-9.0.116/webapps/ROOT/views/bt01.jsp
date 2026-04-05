<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 05/04/2026
  Time: 2:22 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>bt01</title>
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
    <textarea rows="15" cols="200">public class RechargeService {
    private PaymentGateway gateway;

    public RechargeService() {
        // Lỗi: Tự khởi tạo thủ công (Hard-code dependency)
        this.gateway = new InternalPaymentGateway(); <--- nen thoi mot phuong thuc khac linh hoat hon
    }

    public void processRecharge(String username, double amount) {
        gateway.pay(amount);
        System.out.println("Nạp " + amount + " cho " + username);
    }
}</textarea>
<p>Class tự kiểm soát dependency thay vì để container/framework quản lý.</p>
<p>chi goi duy nhat mot phuong thuc thanh toan</p>
<p></p>
</body>
</html>
