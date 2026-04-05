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
  <title>bt04</title>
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
    .container {
      display: flex;
      gap: 20px;
      padding: 20px;
    }

    .box {
      flex: 1;
      border: 1px solid #ccc;
      padding: 15px;
      background-color: #f9f9f9;
    }

    h3 {
      margin-bottom: 10px;
      color: #333;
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
<div class="container">
  <div class="box">
    <p>input</p>
    <p>Tên món ăn: Ví dụ "Mì xào bò"</p>
    <p>Số lượng yêu cầu: Ví dụ 1 suất</p>
    <p>Thông tin tài khoản người dùng: ID người dùng, số dư hiện tại</p>
  </div>

  <div class="box">
    <p>output</p>
    <p>Thành công:</p>
    <p>Trả về thông báo "Đặt món thành công"</p>
    <p>Cập nhật kho (giảm số lượng món ăn)</p>
    <p>Cập nhật số dư tài khoản (trừ tiền)</p>

    <p>Thất bại:</p>
    <p>Nếu món ăn hết hàng → "Xin lỗi, món ăn đã hết"</p>
    <p>Nếu số dư tài khoản không đủ → "Số dư không đủ để thanh toán"</p>
  </div>
</div>
<textarea cols="40" rows="10">
    các bước xử lý logic
    1. Nhận yêu cầu đặt món từ người dùng.

    2. Kiểm tra kho:

    Nếu số lượng món ăn < yêu cầu → trả về lỗi "Hết hàng".

    3. Kiểm tra số dư tài khoản:

    Nếu số dư < giá món × số lượng → trả về lỗi "Không đủ tiền".

    4. Thực hiện giao dịch:

    Giảm số lượng món trong kho.

    Trừ tiền từ tài khoản người dùng.

    5. Trả về kết quả:

    Thành công → "Đặt món thành công".

    Thất bại → thông báo lỗi tương ứng.
</textarea>

</body>
</html>