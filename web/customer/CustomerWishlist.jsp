<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Wishlist</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #1e3c72; border-bottom: 2px solid #ddd; padding-bottom: 10px; margin-top: 0; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1e3c72; color: white; text-transform: uppercase; font-size: 14px; }
        tr:hover { background: #f8f9fa; }
        .empty-wishlist { color: #d9534f; font-size: 16px; font-weight: bold; padding: 30px !important; }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp"/> 
    
    <div class="main-content">
        <h2>My Wishlist</h2>
        <table>
            <tr>
                <th>Car ID</th>
                <th>Serial Number</th>
                <th>Model</th>
                <th>Color</th>
                <th>Year</th>
                <th>Price</th>
            </tr>
            <c:choose>
                <c:when test="${not empty wishlist}">
                    <c:forEach var="car" items="${wishlist}">
                        <tr>
                            <td>${car.carID}</td>
                            <td>${car.serialNumber}</td>
                            <td><strong>${car.model}</strong></td>
                            <td>${car.colour}</td>
                            <td>${car.year}</td>
                            <td style="color: #d9534f; font-weight: bold;">$${car.carPrice}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="6" class="empty-wishlist">Your wishlist is currently empty.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </table>
    </div>
</body>
</html>