<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Service Tickets Management</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
        h2 { color: #1A2980; margin: 0; }
        
        .add-new { background: #27ae60; color: white; text-decoration: none; padding: 10px 20px; border-radius: 5px; font-weight: bold; transition: 0.3s; }
        .add-new:hover { background: #219150; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-top: 20px; }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1A2980; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        
        .msg { color: #e74c3c; font-weight: bold; text-align: center; margin-bottom: 10px; }
    </style>
</head>
<body>
    <c:if test="${empty sessionScope.saleLogin}">
        <c:redirect url="loginPage.jsp?errorMechanic=You Must Login First !!!"/>
    </c:if>

    <jsp:include page="saleDashBoard.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h2>Service Tickets Management</h2>
            <a href="sale/createServiceTicket.jsp" class="add-new">+ Create Service Ticket</a>
        </div>

        <div class="msg">
            ${requestScope.ticketExist}
            ${requestScope.errorCreate}
            ${requestScope.wrong}
        </div>

        <table>
            <thead>
                <tr>
                    <th>Service Ticket ID</th>
                    <th>Date Received</th>
                    <th>Date Returned</th>
                    <th>Customer ID</th>
                    <th>Car ID</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="s" items="${requestScope.serviceTicket}">
                    <tr>
                        <td><strong>${s.serviceTicketID}</strong></td>
                        <td>${s.dateReceived}</td>
                        <td>${s.dateReturned}</td>
                        <td>${s.custID}</td>
                        <td style="color: #1A2980; font-weight: bold;">${s.carID}</td> 
                    </tr>
                </c:forEach>    
            </tbody>
        </table>
    </div>
</body>
</html>