<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Part | Inventory</title>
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

    <jsp:include page="saleDashBoard.jsp" />

    <div class="main-content">
        <a href="${pageContext.request.contextPath}/ShowListPartServlet" class="btn-back">← Back to Inventory</a>

        <div class="form-card">
            <h2>Add New Part</h2>
            <form action="${pageContext.request.contextPath}/AddPartServlet" method="POST">
                <div class="form-group">
                    <label>Part ID</label>
                    <input type="number" name="partID" required placeholder="Enter unique Part ID">
                </div>
                <div class="form-group">
                    <label>Part Name</label>
                    <input type="text" name="partName" required placeholder="e.g., Brake Pads">
                </div>
                <div class="form-group">
                    <label>Purchase Price ($)</label>
                    <input type="number" step="0.01" min="0" name="purchasePrice" required placeholder="Cost to buy">
                </div>
                <div class="form-group">
                    <label>Retail Price ($)</label>
                    <input type="number" step="0.01" min="0" name="retailPrice" required placeholder="Price for customer">
                </div>
                <input type="submit" value="Create Part">
            </form>
        </div>
    </div>
</body>
</html>