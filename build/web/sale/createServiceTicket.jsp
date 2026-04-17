<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Create Service Ticket</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 500px; margin: 0 auto; }
        h2 { color: #1A2980; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; margin-top: 0; text-align: center; }
        
        .btn-back { display: inline-block; background: #6c757d; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; margin-bottom: 20px; transition: 0.3s; }
        .btn-back:hover { background: #5a6268; }

        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 5px; font-size: 14px; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; outline: none; }
        .form-group input:focus { border-color: #1A2980; }

        input[type="submit"] { background: #1A2980; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        input[type="submit"]:hover { background: #26D0CE; }
    </style>
</head>
<body>
    <c:if test="${empty sessionScope.saleLogin}">
        <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
    </c:if>

    <jsp:include page="saleDashBoard.jsp"/>

    <div class="main-content">
        <a href="${pageContext.request.contextPath}/ServiceTicketServlet" class="btn-back">← Back to Tickets</a>

        <div class="form-card">
            <h2>Create Service Ticket</h2>
            <form action="${pageContext.request.contextPath}/CreateServiceTicketServelet" accept-charset="UTF-8">
                <div class="form-group">
                    <label>Ticket ID</label>
                    <input type="number" name="serviceTicketID" required placeholder="Enter Ticket ID">
                </div>
                <div class="form-group">
                    <label>Date Received</label>
                    <input type="date" name="dateReceived" required>
                </div>
                <div class="form-group">
                    <label>Date Returned</label>
                    <input type="date" name="dateReturned" required>
                </div>
                <div class="form-group">
                    <label>Customer ID</label>
                    <input type="number" name="custID" required placeholder="ID of the car owner">
                </div>
                <div class="form-group">
                    <label>Car ID</label>
                    <input type="number" name="carID" required placeholder="ID of the car to be serviced">
                </div>
                <input type="submit" value="Generate Ticket">
            </form>
        </div>
    </div>
</body>
</html>