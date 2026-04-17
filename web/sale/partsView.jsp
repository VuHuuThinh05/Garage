<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Parts Management</title>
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
        
        .success-msg { color: #27ae60; font-weight: bold; margin-bottom: 10px; }
        .error-msg { color: #e74c3c; font-weight: bold; margin-bottom: 10px; }
        .empty-msg { color: #888; font-style: italic; text-align: center; padding: 20px; }
    </style>
    <script type="text/javascript">
        function doDelete(partID) {
            if (confirm("Are you sure you want to delete part with ID: " + partID + "?")) {
                window.location.href = "${pageContext.request.contextPath}/DeletePartServlet?partId=" + partID;
            }
        }
    </script>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h2>Parts Inventory Management</h2>
            <a href="${pageContext.request.contextPath}/sale/addPart.jsp" class="add-new">+ Add New Part</a>
        </div>

        <form action="${pageContext.request.contextPath}/SearchPartServlet" method="POST" accept-charset="UTF-8" class="search-box">
            <input type="text" placeholder="Search by Part Name..." name="search" value="${param.search}">
            <input type="submit" value="Search">
        </form>

        <div class="success-msg">${requestScope.success}</div>
        <div class="error-msg">${requestScope.error}</div>

        <c:choose>
            <c:when test="${not empty partList}">
                <table>
                    <thead>
                        <tr>
                            <th>Part ID</th>
                            <th>Part Name</th>
                            <th>Purchase Price ($)</th>
                            <th>Retail Price ($)</th>
                            <th>Update</th>
                            <th>Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="part" items="${partList}">
                            <tr>
                                <td><strong>${part.partID}</strong></td>
                                <td style="text-align: left; font-weight: bold; color: #1A2980;">${part.partName}</td>
                                <td>${part.purchasePrice}</td>
                                <td style="color: #27ae60; font-weight: bold;">${part.retailPrice}</td>
                                <td><a href="${pageContext.request.contextPath}/UpdatePartServlet?partId=${part.partID}" class="btn btn-update">Update</a></td>
                                <td><button type="button" class="btn btn-delete" onclick="doDelete('${part.partID}')">Delete</button></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-msg">No parts available in inventory.</div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>