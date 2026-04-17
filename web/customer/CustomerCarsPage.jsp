<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Cars Page</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #1e3c72; border-bottom: 2px solid #ddd; padding-bottom: 10px; margin-top: 0; }
        .msg { color: #28a745; font-weight: bold; margin-bottom: 15px; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1e3c72; color: white; text-transform: uppercase; font-size: 14px; }
        tr:hover { background: #f8f9fa; }
        
        .btn-action { background: #28a745; color: white; text-decoration: none; padding: 8px 12px; border-radius: 5px; font-size: 13px; font-weight: bold; transition: 0.3s; }
        .btn-action:hover { background: #218838; box-shadow: 0 2px 5px rgba(0,0,0,0.2); }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp" />

    <div class="main-content">
        <h2>List Cars Available</h2>
        <div class="msg">${requestScope.message}</div>
        
        <table>
            <tr>
                <th>Car ID</th>
                <th>Serial Number</th>
                <th>Model</th>
                <th>Color</th>
                <th>Year</th>
                <th>Price</th>
                <th>Action</th>
            </tr>
            <c:forEach items="${requestScope.listCar}" var="c">
                <tr>
                    <td>${c.carID}</td>
                    <td>${c.serialNumber}</td>
                    <td><strong>${c.model}</strong></td>
                    <td>${c.colour}</td>
                    <td>${c.year}</td>
                    <td style="color: #d9534f; font-weight: bold;">$${c.carPrice}</td>
                    <td><a class="btn-action" href="${pageContext.request.contextPath}/AddToWishlistServlet?carID=${c.carID}">+ Add to Wishlist</a></td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>