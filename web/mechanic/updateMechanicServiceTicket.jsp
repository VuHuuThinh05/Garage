<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Active Tasks</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #2C3E50; margin-bottom: 20px; }
        
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }

        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 12px; text-align: center; border-bottom: 1px solid #eee; vertical-align: middle; }
        th { background: #2C3E50; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #fdfdfd; }

        /* Input bên trong bảng */
        td input[type="text"], td input[name="ServiceTicketID"], td input[name="ServiceID"], td input[name="mechanicID"] {
            width: 90%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; text-align: center; transition: 0.3s;
        }
        td input[readonly] { background: transparent; border: none; font-weight: bold; color: #555; outline: none; }
        td input:focus:not([readonly]) { border-color: #4CA1AF; box-shadow: 0 0 5px rgba(76, 161, 175, 0.4); outline: none; }

        td input[type="submit"] { background: #17a2b8; color: white; border: none; padding: 8px 15px; border-radius: 4px; cursor: pointer; font-weight: bold; transition: 0.3s; }
        td input[type="submit"]:hover { background: #138496; }
    </style>
</head>
<body>
    <jsp:include page="mechanicDasboard.jsp"/>

    <div class="main-content">
        <h2>Update Task Progress</h2>

        <c:choose>
            <c:when test="${empty requestScope.listMechanicTicket}">
                <div class="alert alert-error">No active tasks assigned to you right now!</div>
            </c:when>
            <c:otherwise>
                <c:if test="${not empty requestScope.error}">
                    <div class="alert alert-error">${requestScope.error}</div>
                </c:if>
                <c:if test="${not empty requestScope.message}">
                    <div class="alert alert-success">${requestScope.message}</div>
                </c:if>

                <table>
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Service ID</th>
                            <th>Mechanic ID</th>
                            <th width="10%">Hours</th>
                            <th width="25%">Comment</th>
                            <th width="15%">Rate</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${requestScope.listMechanicTicket}" var="c">
                            <form action="${pageContext.request.contextPath}/UpdateServiceTicketServlet" method="post" accept-charset="UTF-8">
                                <tr>
                                    <td><input name="ServiceTicketID" value="${c.serviceTicketID}" readonly></td>
                                    <td><input name="ServiceID" value="${c.serviceID}" readonly></td>
                                    <td><input name="mechanicID" value="${c.mechanicID}" readonly></td>
                                    <td><input type="text" name="hours" value="${c.hours}"></td>
                                    <td><input type="text" name="comment" value="${c.comment}" placeholder="Enter notes..."></td>
                                    <td><input type="text" name="rate" value="${c.rate}" placeholder="Good, Excellent..."></td>
                                    <td><input type="submit" value="SAVE"></td>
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