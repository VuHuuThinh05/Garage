<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Cars</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
        h2 { color: #1A2980; margin: 0; }
        
        .add-new { background: #27ae60; color: white; text-decoration: none; padding: 10px 20px; border-radius: 5px; font-weight: bold; transition: 0.3s; }
        .add-new:hover { background: #219150; }
        
        .search-box { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 20px; display: flex; gap: 10px; flex-wrap: wrap; }
        .search-box input[type="text"], .search-box input[type="number"] { flex: 1; padding: 10px; border: 1px solid #ccc; border-radius: 5px; outline: none; min-width: 150px; }
        .search-box input[type="submit"] { background: #1A2980; color: white; border: none; padding: 10px 30px; border-radius: 5px; cursor: pointer; font-weight: bold; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1A2980; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        
        .btn { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold; color: white; }
        .btn-update { background: #3498db; } .btn-update:hover { background: #2980b9; }
        .btn-delete { background: #e74c3c; cursor: pointer; border: none; } .btn-delete:hover { background: #c0392b; }
        .error { color: red; font-weight: bold; margin-bottom: 10px; }
    </style>
    <script>
        function doDelete(carID) {
            if (carID && confirm("Are you sure you want to delete car ID: " + carID + "?")) {
                window.location.href = "${pageContext.request.contextPath}/DeleteCarServlet?carID=" + carID;
            }
        }
    </script>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />
    <div class="main-content">
        <div class="page-header">
            <h2>Inventory: Car Management</h2>
            <a class="add-new" href="sale/addCar.jsp">+ Add New Car</a>
        </div>

        <form class="search-box" action="${pageContext.request.contextPath}/CarManageServlet" accept-charset="UTF-8">
            <input type="text" name="serialNumber" placeholder="Serial Number" value="${param.serialNumber}">
            <input type="text" name="model" placeholder="Model" value="${param.model}">
            <input type="number" name="year" placeholder="Year" value="${param.year}">
            <input type="submit" value="Filter">
        </form>

        <div class="error">${requestScope.errorDelete} ${requestScope.refuseDelete}</div>

        <table>
            <thead>
                <tr>
                    <th>Car ID</th> 
                    <th>Serial Number</th>
                    <th>Model</th>
                    <th>Color</th>
                    <th>Year</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${requestScope.carList}">
                    <tr>
                        <td><strong>${c.carID}</strong></td>
                        <td>${c.serialNumber}</td>
                        <td style="color: #1A2980; font-weight: bold;">${c.model}</td>
                        <td>${c.colour}</td>
                        <td>${c.year}</td>
                        <td style="color: #27ae60; font-weight: bold;">$${c.carPrice}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/UpdateCarsServlet?carId=${c.carID}" class="btn btn-update">Edit</a>
                            <button onclick="doDelete('${c.carID}')" class="btn btn-delete">Delete</button>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>