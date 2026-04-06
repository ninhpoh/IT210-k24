<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 06/04/2026
  Time: 9:37 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<h2>Hello, ${sessionScope.loggedUser}! Vai tro: ${sessionScope.role}</h2>

<table border="1">
  <tr>
    <th>Id</th>
    <th>San pham</th>
    <th>Tien</th>
    <th>Ngay dat</th>
  </tr>
  <c:forEach var="order" items="${orders}">
    <tr>
      <td>${order.orderId}</td>
      <td>${order.productName}</td>
      <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="VND"/></td>
      <td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></td>
    </tr>
  </c:forEach>
</table>

<p>Tong luot xem he thong: ${applicationScope.totalViewCount}</p>
<a href="/logout">logout</a>

