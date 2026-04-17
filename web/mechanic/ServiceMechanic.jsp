<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Service Master | Mechanic</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
        h2 { color: #2C3E50; margin: 0; }
        
        .add-new { background: #27ae60; color: white; text-decoration: none; padding: 10px 20px; border-radius: 5px; font-weight: bold; transition: 0.3s; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .add-new:hover { background: #219150; transform: translateY(-2px); }
        
        .message { color: #d9534f; font-weight: bold; margin-bottom: 15px; }

        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #2C3E50; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }

        .btn { padding: 8px 15px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 13px; transition: 0.3s; display: inline-block; }
        .btn-update { background: #2980b9; color: white; }
        .btn-update:hover { background: #1c638d; }
        .btn-delete { background: #e74c3c; color: white; }
        .btn-delete:hover { background: #c0392b; }
    </style>
    <script>
        function doDelete(serviceID) {
            if (confirm("Are you sure you want to delete Service ID: " + serviceID + "?")) {
                window.location.href = "${pageContext.request.contextPath}/DeleteServiceServlet?serviceID=" + serviceID;
            }
        }
    </script>
</head>
<body>
    <jsp:include page="mechanicDasboard.jsp"/>

    <div class="main-content">
        <div class="page-header">
            <h2>Dịch Vụ Sửa Chữa (Service Master)</h2>
            <a class="add-new" href="mechanic/addService.jsp">+ Add New Service</a>
        </div>
        
        <c:if test="${not empty requestScope.message}">
            <div class="message">${requestScope.message}</div>
        </c:if>

        <table>
            <thead>
                <tr>
                    <th>Service ID</th>     
                    <th>Service Name</th>
                    <th>Hourly Rate ($)</th>
                    <th>Update</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${requestScope.serviceList}" var="c">
                    <tr>
                        <td><strong>${c.serviceID}</strong></td>
                        <td style="text-align: left; font-weight: 500;">${c.serviceName}</td>
                        <td style="color: #27ae60; font-weight: bold;">$${c.hourlyRate}/hr</td>
                        <td><a class="btn btn-update" href="${pageContext.request.contextPath}/updateServiceServlet?serviceID=${c.serviceID}">Update</a></td>
                        <td><a class="btn btn-delete" href="#" onclick="doDelete('${c.serviceID}')">Delete</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>