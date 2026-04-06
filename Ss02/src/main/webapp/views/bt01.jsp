<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 06/04/2026
  Time: 7:19 CH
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
<div style="background: aliceblue; padding: 10px; border-radius: 20px">
    <p>Lỗi trong MyWebAppInitializer.java</p>
    <p>Servlet được đăng ký với mapping "/api/*" -> dispatcher chi lay dc duong dan bat dau "/api/*" </p>
    <p>khi goi  /welcome thi khong khop voi mapping nen ko hien luon bi 404</p>
</div>
<div style="background: mediumaquamarine; padding: 10px; border-radius: 20px">
    <p>Lỗi trong WebConfig.java</p>
    <textarea rows="4" cols="50">
@Configuration
@EnableWebMvc
@ComponentScan(basePackages = {"re.ss02"}) ---> nen cho nay la @ComponentScan(basePackages = "com.demo.service")

public class WebConfig {
    @Bean
    public ViewResolver viewResolver() {
        InternalResourceViewResolver viewResolver = new InternalResourceViewResolver();
        viewResolver.setPrefix("/views/");
        viewResolver.setSuffix(".jsp");
        return viewResolver;
    }
}
    </textarea>
    <p>Spring sẽ chỉ quét các bean trong package com.demo.service</p>
    <p> @Controller  thuong nay dc de o mot package rieng nen ko the quet  toi -> loi 404</p>
</div>
<div style="background: darkgray; padding: 10px; border-radius: 20px">
    <p >Tổng hợp</p>
    <p> Nếu chỉ sửa lỗi 1 (Servlet Mapping) mà không sửa lỗi 2 (ComponentScan), DispatcherServlet sẽ nhận được request /welcome.</p>
    <p> vì không có Controller nào được quét vào context, DispatcherServlet không tìm thấy handler → ứng dụng vẫn không chạy được.</p>
</div>
</body>
</html>
