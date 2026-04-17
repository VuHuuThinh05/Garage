<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Service</title>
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
        .form-group input:focus { border-color: #4CA1AF; box-shadow: 0 0 5px rgba(76, 161, 175, 0.3); }
        
        input[type="submit"] { background: #2C3E50; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; margin-top: 10px; transition: 0.3s; }
        input[type="submit"]:hover { background: #4CA1AF; }
        
        .error { color: red; font-weight: bold; margin-bottom: 15px; }
    </style>
</head>
<body>
    <c:choose>
        <c:when test="${empty sessionScope.mechanicLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:when>
        <c:otherwise>
            <jsp:include page="mechanicDasboard.jsp"/>

            <div class="main-content">
                <a href="${pageContext.request.contextPath}/ServiceServlet" class="btn-back">← Back</a>
                
                <div class="form-card">
                    <h2>Add New Service</h2>
                    <c:if test="${not empty requestScope.error}">
                        <div class="error">${requestScope.error}</div>
                    </c:if>
                    
                    <form action="${pageContext.request.contextPath}/addServiceServlet" method="post" accept-charset="UTF-8">
                        <div class="form-group">
                            <label>Service ID</label>
                            <input type="number" name="serviceID" required placeholder="Enter unique ID">
                        </div>
                        <div class="form-group">
                            <label>Service Name</label>
                            <input type="text" name="serviceName" required placeholder="e.g., Oil Change">
                        </div>
                        <div class="form-group">
                            <label>Hourly Rate ($)</label>
                            <input type="number" name="hourlyRate" required placeholder="Enter rate">
                        </div>
                        <input type="submit" value="Add Service">
                    </form>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</body>
</html>