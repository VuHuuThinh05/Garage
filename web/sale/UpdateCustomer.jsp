<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Customer</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); max-width: 500px; margin: 0 auto; }
        h2 { color: #1A2980; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; margin-top: 0; text-align: center; }
        
        .btn-back { display: inline-block; background: #6c757d; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; margin-bottom: 20px; transition: 0.3s; }
        .btn-back:hover { background: #5a6268; }

        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 5px; font-size: 14px; }
        .form-group input[type="text"] { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; outline: none; transition: 0.3s;}
        .form-group input[readonly] { background: #e9ecef; color: #666; cursor: not-allowed; }
        .form-group input[type="text"]:focus:not([readonly]) { border-color: #1A2980; }
        
        .radio-group { display: flex; gap: 20px; margin-top: 5px; }
        .radio-group label { font-weight: normal; cursor: pointer; display: flex; align-items: center; }
        .radio-group input { margin-right: 5px; }

        input[type="submit"] { background: #27ae60; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        input[type="submit"]:hover { background: #219150; }
        
        .msg { color: #e74c3c; font-weight: bold; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp"/>
    <div class="main-content">
        <a href="${pageContext.request.contextPath}/searchCustomerServlet" class="btn-back">← Back to Customers</a>
        
        <div class="form-card">
            <h2>Update Customer Info</h2>
            <div class="msg">${requestScope.updateFail}</div>

            <c:set var="c" value="${requestScope.custUpdate}"/>
            <form action="${pageContext.request.contextPath}/UpdateCustomerServlet" accept-charset="UTF-8" method="post"> 
                <div class="form-group">
                    <label>Customer ID</label>
                    <input type="text" name="custID" readonly value="${c.custID}">
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="custName" value="${c.custName}" required>
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="custPhone" value="${c.phone}">
                </div>
                <div class="form-group">
                    <label>Gender</label>
                    <div class="radio-group">
                        <label><input type="radio" id="male" name="sex" value="M" ${c.sex.trim() eq 'M' ? 'checked':''}> Male</label>
                        <label><input type="radio" id="female" name="sex" value="F" ${c.sex.trim() eq 'F' ? 'checked':''}> Female</label>
                    </div>
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="custAddress" value="${c.cusAddress}">
                </div>
                <input type="submit" value="Save Changes">
            </form>
        </div>
    </div>
</body>
</html>