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
    <title>bt02</title>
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
<textarea cols="40" rows="10">@Component
public class PlaySession {
    private double playTime = 0;

    public void addTime(double time) {
        this.playTime += time;
    }
}</textarea>
<p>vi cac tai khoan dung chung component (utils) nen gia su tk a dung thi tk b cung se bi tru theo</p>
</body>
</html>
