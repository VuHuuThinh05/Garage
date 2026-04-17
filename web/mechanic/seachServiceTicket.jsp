<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Tickets</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #2C3E50; margin-bottom: 20px; }

        /* Search Filter Box */
        .search-box { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 30px; display: flex; gap: 15px; align-items: center; flex-wrap: wrap; }
        .search-box input[type="number"], .search-box input[type="text"] { padding: 12px; border: 1px solid #ccc; border-radius: 5px; flex: 1; min-width: 200px; outline: none; }
        .search-box input[type="submit"] { background: #2C3E50; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; }
        .search-box input[type="submit"]:hover { background: #4CA1AF; }

        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #2C3E50; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        .msg-empty { color: #e74c3c; font-size: 16px; font-weight: bold; background: white; padding: 20px; border-radius: 8px; }
    </style>
</head>
<body>
    <jsp:include page="mechanicDasboard.jsp" />

    <div class="main-content">
        <h2>Search Service Tickets</h2>

        <form class="search-box" accept-charset="UTF-8" action="${pageContext.request.contextPath}/ServiceTicketMechanicServlet" method="post">
            <input type="number" placeholder="Customer ID" name="custID" value="${param.custID}">
            <input type="number" placeholder="Car ID" name="carID" value="${param.carID}">
            <input type="text" name="dateReceived" placeholder="Date Received (YYYY-MM-DD)" value="${param.dateReceived}">
            <input type="submit" value="SEARCH">
        </form>  

        <c:choose>
            <c:when test="${empty requestScope.ticketMechanic}">
                <div class="msg-empty">No Data Found for the given criteria!</div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Date Received</th>
                            <th>Date Returned</th>
                            <th>Customer ID</th>
                            <th>Car ID</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${requestScope.ticketMechanic}" var="c">
                            <tr>
                                <td><strong>${c.serviceTicketID}</strong></td>
                                <td>${c.dateReceived}</td>
                                <td>${c.dateReturned}</td>
                                <td>${c.custID}</td>
                                <td>${c.carID}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>