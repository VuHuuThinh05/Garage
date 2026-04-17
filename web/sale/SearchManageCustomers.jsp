<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Management</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
        h2 { color: #1A2980; margin: 0; }
        
        .add-new { background: #27ae60; color: white; text-decoration: none; padding: 10px 20px; border-radius: 5px; font-weight: bold; transition: 0.3s; }
        .add-new:hover { background: #219150; }
        
        .search-box { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 20px; display: flex; gap: 10px; }
        .search-box input[type="text"] { flex: 1; padding: 10px; border: 1px solid #ccc; border-radius: 5px; outline: none; }
        .search-box input[type="submit"] { background: #1A2980; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; font-weight: bold; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1A2980; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        
        .btn { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold; color: white; }
        .btn-update { background: #3498db; } .btn-update:hover { background: #2980b9; }
        .btn-delete { background: #e74c3c; cursor: pointer; border: none; } .btn-delete:hover { background: #c0392b; }
        .msg { color: #e74c3c; font-weight: bold; }
    </style>
    <script>
        function doDelete(custID) {
            if (confirm("Delete Customer ID: " + custID + "?")) {
                window.location.href = "${pageContext.request.contextPath}/DeleteCustomerServlet?custID=" + custID;
            }
        }
    </script>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />
    <div class="main-content">
        <div class="page-header">
            <h2>Customer Management</h2>
            <a class="add-new" href="${pageContext.request.contextPath}/sale/AddCustomer.jsp">+ Add Customer</a>
        </div>
        
        <div class="msg">${requestScope.dFail} ${requestScope.idexist}</div>

        <form class="search-box" action="${pageContext.request.contextPath}/searchCustomerServlet" method="GET" accept-charset="UTF-8">
            <input type="text" name="custName" placeholder="Enter customer name..." value="${param.custName}">
            <input type="submit" value="Search">
        </form>

        <table>
            <thead>
                <tr>
                    <th>Customer ID</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Sex</th>
                    <th>Address</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${requestScope.custList}" var="c">
                    <tr>
                        <td><strong>${c.custID}</strong></td>
                        <td style="text-align: left; font-weight: bold; color: #1A2980;">${c.custName}</td>
                        <td>${c.phone}</td>
                        <td>${c.sex}</td>
                        <td>${c.cusAddress}</td>   
                        <td>
                            <a href="${pageContext.request.contextPath}/UpdateCustomerServlet?custID=${c.custID}" class="btn btn-update">Edit</a>
                            <button onclick="doDelete('${c.custID}')" class="btn btn-delete">Delete</button>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>