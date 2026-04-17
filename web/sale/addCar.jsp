<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Car</title>
    <style>
        /* Mày copy y hệt thẻ <style> của AddCustomer.jsp (phần 5) paste vào đây cho đồng bộ */
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 500px; margin: 0 auto; }
        h2 { color: #1A2980; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; margin-top: 0; }
        .btn-back { display: inline-block; background: #6c757d; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 5px; font-size: 14px; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; outline: none; }
        input[type="submit"] { background: #1A2980; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; }
    </style>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />
    <div class="main-content">
        <a href="${pageContext.request.contextPath}/CarManageServlet" class="btn-back">← Back</a>
        
        <div class="form-card">
            <h2>Add New Car</h2>
            <h4 style="color: red; text-align: center;">${requestScope.carContains}</h4>
            <form action="${pageContext.request.contextPath}/AddCarServlet" accept-charset="UTF-8" method="post">
                <div class="form-group"><label>Car ID</label><input type="number" name="carID" required></div>
                <div class="form-group"><label>Serial Number</label><input type="text" name="serialNumber" required></div>
                <div class="form-group"><label>Model</label><input type="text" name="model" required></div>
                <div class="form-group"><label>Colour</label><input type="text" name="colour" required></div>
                <div class="form-group"><label>Year</label><input type="number" name="year" required></div>
                <div class="form-group"><label>Price ($)</label><input type="text" name="carPrice" required></div>
                <input type="submit" value="Save Car">
            </form>
        </div>
    </div>
</body>
</html>