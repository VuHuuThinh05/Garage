<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <style>
        /* CSS cho Sidebar Mechanic */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 260px;
            height: 100vh;
            /* Tone màu công nghiệp cho thợ máy */
            background: linear-gradient(180deg, #2C3E50 0%, #4CA1AF 100%);
            box-shadow: 4px 0 15px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            color: white;
            z-index: 1000;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .sidebar-header {
            padding: 30px 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .sidebar-header h2 {
            margin: 0;
            font-size: 22px;
            letter-spacing: 1px;
            color: #ffcc00;
            text-transform: uppercase;
        }

        .sidebar-header p {
            margin: 10px 0 0;
            font-size: 14px;
            color: #e0e0e0;
        }

        .nav-links {
            display: flex;
            flex-direction: column;
            padding: 20px 0;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            padding: 15px 25px;
            font-size: 15px;
            font-weight: 500;
            border-left: 4px solid transparent;
            transition: all 0.3s ease;
        }

        .nav-links a:hover {
            background: rgba(255, 255, 255, 0.1);
            border-left: 4px solid #ffcc00;
            color: #ffcc00;
        }

        .logout-box {
            margin-top: auto;
            margin-bottom: 30px;
        }

        .logout-box a {
            color: #ff4d4d;
        }

        .logout-box a:hover {
            background: rgba(255, 77, 77, 0.1);
            border-left: 4px solid #ff4d4d;
            color: #ff4d4d;
        }
    </style>
</head>
<body>
    <c:choose>
        <c:when test="${empty sessionScope.mechanicLogin}">
            <c:redirect url="../login/loginPage.jsp?timeOut=You Must Login First !!!"/>
        </c:when>
        <c:otherwise>
            <div class="sidebar">
                <div class="sidebar-header">
                    <h2>MECHANIC PANEL</h2>
                    <p>Welcome, <b>[${mechanicLogin.name}]</b></p>
                </div>
                <div class="nav-links">
                    <a href="${pageContext.request.contextPath}/ServiceTicketMechanicServlet">Search Service Tickets</a>
                    <a href="${pageContext.request.contextPath}/UpdateServiceTicketServlet?mechanicId=${sessionScope.mechanicLogin.id}">My Active Tasks</a>
                    <a href="${pageContext.request.contextPath}/ServiceServlet">Manage Services Master</a>
                </div>
                <div class="nav-links logout-box">
                    <a href="${pageContext.request.contextPath}/logOutServlet">Logout</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</body>
</html>