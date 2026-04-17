<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Service</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 500px; margin-top: 20px; }
        h2 { color: #2C3E50; margin-bottom: 20px; border-bottom: 2px solid #eee; padding-bottom: 10px; }
        
        .btn-back { display: inline-block; background: #6c757d; color: white; text-decoration: none; padding: 8px 15px; border-radius: 5px; margin-bottom: 20px; font-weight: bold; }
        .btn-back:hover { background: #5a6268; }

        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 5px; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; outline: none; }
        .form-group input[readonly] { background: #e9ecef; color: #666; cursor: not-allowed; }
        .form-group input:focus:not([readonly]) { border-color: #4CA1AF; box-shadow: 0 0 5px rgba(76, 161, 175, 0.3); }
        
        input[type="submit"] { background: #f39c12; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; margin-top: 10px; transition: 0.3s; }
        input[type="submit"]:hover { background: #d68910; }
    </style>
</head>
<body>
    <jsp:include page="mechanicDasboard.jsp" />

    <div class="main-content">
        <a href="ServiceServlet" class="btn-back">← Back</a>
        
        <div class="form-card">
            <h2>Update Service</h2>
            <c:set value="${requestScope.serviceById}" var="c"/>
            <form action="updateServiceServlet" method="post" accept-charset="UTF-8">
                <div class="form-group">
                    <label>Service ID (Read-only)</label>
                    <input type="number" name="serviceID" value="${c.serviceID}" readonly>
                </div>
                <div class="form-group">
                    <label>Service Name</label>
                    <input type="text" name="serviceName" value="${c.serviceName}">
                </div>
                <div class="form-group">
                    <label>Hourly Rate ($)</label>
                    <input type="number" name="hourlyRate" value="${c.hourlyRate}">
                </div>
                <input type="submit" value="Update Service"> 
            </form>
        </div>
    </div>
</body>
</html>