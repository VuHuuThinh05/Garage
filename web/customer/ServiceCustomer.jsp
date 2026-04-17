<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Service Tickets</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #1e3c72; border-bottom: 2px solid #ddd; padding-bottom: 10px; margin-top: 0; }
        .empty-msg { color: #d9534f; font-size: 16px; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.05); }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-top: 20px; }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1e3c72; color: white; text-transform: uppercase; font-size: 14px; }
        tr:hover { background: #f8f9fa; }
        
        input[type="submit"] { background: #17a2b8; color: white; border: none; padding: 8px 15px; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; }
        input[type="submit"]:hover { background: #138496; }
    </style>
</head>
<body>
    <%
        HttpSession session2 = request.getSession(false);
        if (session2 == null || session2.getAttribute("customerLogin") == null) {
            response.sendRedirect("login/loginPage.jsp?customerTimeOut=You Must Login First !!!");
            return;
        }
    %>
    <jsp:include page="customerDasboard.jsp" />     

    <div class="main-content">
        <h2>My Service Tickets</h2>

        <c:choose>
            <c:when test="${empty requestScope.service}">
                <div class="empty-msg">No service records found.</div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Date Received</th>
                            <th>Date Returned</th>
                            <th>Car ID</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${requestScope.service}"> 
                            <form action="${pageContext.request.contextPath}/ServiceDetaiCustomerServlet">
                                <tr>
                                    <td><strong>${c.serviceTicketID}</strong></td>
                                    <td>${c.dateReceived}</td>
                                    <td>${c.dateReturned}</td>
                                    <td>${c.carID}</td>
                                    <td>
                                        <input type="submit" value="View Details">
                                        <input type="hidden" value="${c.serviceTicketID}" name="serviceTicketID"> 
                                        <input type="hidden" value="${c.custID}" name="custID">
                                        <input type="hidden" value="${c.carID}" name="carID">
                                    </td>
                                </tr>
                            </form>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>