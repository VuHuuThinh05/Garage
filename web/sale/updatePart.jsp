<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Part</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 500px; margin: 0 auto; }
        h2 { color: #1A2980; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; margin-top: 0; text-align: center; }
        
        .btn-back { display: inline-block; background: #6c757d; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; margin-bottom: 20px; transition: 0.3s; }
        .btn-back:hover { background: #5a6268; }

        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 5px; font-size: 14px; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; outline: none; transition: 0.3s;}
        .form-group input[readonly] { background: #e9ecef; color: #666; cursor: not-allowed; }
        .form-group input:focus:not([readonly]) { border-color: #1A2980; }

        input[type="submit"] { background: #27ae60; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        input[type="submit"]:hover { background: #219150; }
        
        .msg { color: #e74c3c; font-weight: bold; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />

    <div class="main-content">
        <a href="${pageContext.request.contextPath}/ShowListPartServlet" class="btn-back">← Back to Inventory</a>

        <div class="form-card">
            <h2>Update Part Details</h2>
            <div class="msg">${requestScope.updateFail}</div>

            <c:set var="c" value="${requestScope.updatePart}" />
            <form action="${pageContext.request.contextPath}/UpdatePartServlet" method="POST" accept-charset="UTF-8">
                <div class="form-group">
                    <label>Part ID</label>
                    <input type="number" name="partId" value="${c.getPartID()}" readonly>
                </div>
                <div class="form-group">
                    <label>Part Name</label>
                    <input type="text" name="partName" value="${c.getPartName()}" required>
                </div>
                <div class="form-group">
                    <label>Purchase Price ($)</label>
                    <input type="number" step="0.01" name="purchasePrice" value="${c.getPurchasePrice()}" required>
                </div>
                <div class="form-group">
                    <label>Retail Price ($)</label>
                    <input type="number" step="0.01" name="retailPrice" value="${c.getRetailPrice()}" required>
                </div>
                <input type="submit" value="Save Changes">
            </form>
        </div>
    </div>
</body>
</html>