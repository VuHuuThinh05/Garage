<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Dashboard</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .dashboard-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; margin-bottom: 30px; }
        .card { background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        h2 { color: #1A2980; margin-top: 0; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 15px; font-size: 18px; }
        
        .form-group { margin-bottom: 15px; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; outline: none; }
        .form-group input:focus { border-color: #1A2980; }
        
        input[type="submit"] { background: #1A2980; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; font-weight: bold; width: 100%; }
        input[type="submit"]:hover { background: #26D0CE; }

        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1A2980; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        
        .btn-delete { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold; background: #e74c3c; color: white; display: inline-block; }
        .btn-delete:hover { background: #c0392b; }
    </style>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp" />

    <div class="main-content">
        <h2 style="font-size: 24px; margin-bottom: 30px;">Quick Customer Management</h2>
        
        <div class="dashboard-grid">
            <div class="card">
                <h2>Search Customer</h2>
                <form action="CustomerController" method="post">
                    <input type="hidden" name="action" value="search">
                    <div class="form-group">
                        <input type="text" name="searchName" placeholder="Enter customer name...">
                    </div>
                    <input type="submit" value="Search">
                </form>
            </div>

            <div class="card">
                <h2>Quick Add Customer</h2>
                <form action="CustomerController" method="post">
                    <input type="hidden" name="action" value="create">
                    <div class="form-group"><input type="text" name="custName" placeholder="Full Name" required></div>
                    <div class="form-group"><input type="text" name="phone" placeholder="Phone Number"></div>
                    <div class="form-group"><input type="text" name="sex" placeholder="Sex (M/F)"></div>
                    <div class="form-group"><input type="text" name="cusAddress" placeholder="Address"></div>
                    <input type="submit" value="Add Customer" style="background: #27ae60;">
                </form>
            </div>
        </div>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Sex</th>
                    <th>Address</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${customers}" var="customer">
                    <tr>
                        <td><strong>${customer.custID}</strong></td>
                        <td style="color: #1A2980; font-weight: bold; text-align: left;">${customer.custName}</td>
                        <td>${customer.phone}</td>
                        <td>${customer.sex}</td>
                        <td>${customer.cusAddress}</td>
                        <td>
                            <a href="CustomerController?action=delete&custID=${customer.custID}" class="btn-delete">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>