<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Change Profile</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #1e3c72; border-bottom: 2px solid #ddd; padding-bottom: 10px; margin-top: 0; }
        
        .profile-card {
            background: white; padding: 30px; border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); max-width: 600px; margin-top: 20px;
        }
        
        .form-group { margin-bottom: 20px; text-align: left; }
        .form-group label { display: block; font-weight: bold; color: #555; margin-bottom: 8px; }
        .form-group input[type="text"], .form-group input[type="number"] {
            width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 5px; font-size: 15px; outline: none; transition: 0.3s; box-sizing: border-box;
        }
        .form-group input[type="text"]:focus, .form-group input[type="number"]:focus { border-color: #1e3c72; }
        
        .radio-group { display: flex; gap: 20px; margin-top: 10px; }
        .radio-group label { font-weight: normal; cursor: pointer; display: flex; align-items: center; }
        .radio-group input { margin-right: 8px; }
        
        input[type="submit"] {
            background: #28a745; color: white; border: none; padding: 12px 25px;
            font-size: 16px; border-radius: 5px; cursor: pointer; font-weight: bold; transition: 0.3s; width: 100%;
        }
        input[type="submit"]:hover { background: #218838; }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp" />

    <div class="main-content">
        <h2>Update Profile</h2>
        <c:set value="${requestScope.customer}" var="c"/>
        
        <div class="profile-card">
            <form action="${pageContext.request.contextPath}/ChangeProfileServlet" method="post" accept-charset="UTF-8">
                <div class="form-group">
                    <label>Customer ID (Read Only)</label>
                    <input type="number" name="custID" readonly value="${c.custID}" style="background: #e9ecef;">
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="custName" value="${c.custName}">
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="number" name="phone" value="${c.phone}">
                </div>
                <div class="form-group">
                    <label>Gender</label>
                    <div class="radio-group">
                        <label><input type="radio" name="sex" value="M" ${c.sex.trim() eq 'M' ? 'checked' : ''}> Male</label>
                        <label><input type="radio" name="sex" value="F" ${c.sex.trim() eq 'F' ? 'checked' : ''}> Female</label>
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