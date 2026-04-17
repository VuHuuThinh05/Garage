<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sales Invoice Page</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .invoice-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); margin-bottom: 30px; }
        h2 { color: #1A2980; margin-top: 0; border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; }
        
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .form-group { display: flex; flex-direction: column; }
        .form-group label { font-weight: bold; color: #555; margin-bottom: 8px; font-size: 14px; }
        .form-group input, .form-group select { padding: 12px; border: 1px solid #ccc; border-radius: 6px; outline: none; transition: 0.3s; }
        .form-group input:focus, .form-group select:focus { border-color: #1A2980; }
        .form-group input[readonly] { background: #e9ecef; }
        
        .btn-submit { background: #27ae60; color: white; border: none; padding: 12px 30px; font-size: 16px; border-radius: 6px; cursor: pointer; font-weight: bold; margin-top: 20px; grid-column: span 2; transition: 0.3s; }
        .btn-submit:hover { background: #219150; }

        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1A2980; color: white; text-transform: uppercase; font-size: 13px; }
        tr:hover { background: #f8f9fa; }
        .badge { padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; color: white; }
        .badge-processed { background: #28a745; } .badge-in-process { background: #f39c12; color: #000; }
    </style>
</head>
<body>
    <jsp:include page="saleDashBoard.jsp"/>
    <div class="main-content">
        <h3 style="color: #27ae60;">${requestScope.success}</h3>
        <h3 style="color: #e74c3c;">${requestScope.error}</h3>

        <div class="invoice-card">
            <h2>+ Create New Invoice</h2>
            <form action="${pageContext.request.contextPath}/CreateInvoiceServlet" accept-charset="UTF-8" class="form-grid">
                <div class="form-group">
                    <label>Invoice ID</label>
                    <input type="text" name="invoiceID" placeholder="INV-001" required>
                </div>
                <div class="form-group">
                    <label>Invoice Date</label>
                    <input type="date" name="invoiceDate" required>
                </div>
                <div class="form-group">
                    <label>Sale ID</label>
                    <input type="text" name="saleID" required readonly value="${sessionScope.saleLogin.salesID}">
                </div>
                <div class="form-group">
                    <label>Car ID</label>
                    <input type="text" name="carID" placeholder="CAR-01" required>
                </div>
                <div class="form-group">
                    <label>Customer ID</label>
                    <input type="text" name="custID" placeholder="CUST-01" required>
                </div>
                <div class="form-group">
                    <label>Process Status</label>
                    <select name="process" required>
                        <option value="Processed">Processed</option>
                        <option value="In Process">In Process</option>
                    </select>
                </div>
                <input type="submit" value="Generate Invoice" class="btn-submit">
            </form>
        </div>

        <h2>Recent Sales Invoices</h2>
        <c:choose>
            <c:when test="${not empty listInvoice}">
                <table>
                    <thead>
                        <tr>
                            <th>Invoice ID</th>
                            <th>Date</th>
                            <th>Sale ID</th>
                            <th>Car ID</th>
                            <th>Customer ID</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${requestScope.listInvoice}">
                            <tr>
                                <td><strong>${c.invoiceID}</strong></td>
                                <td>${c.invoiceDate}</td>
                                <td>${c.salesID}</td>
                                <td style="color: #1A2980; font-weight: bold;">${c.carID}</td>
                                <td>${c.custID}</td>
                                <td>
                                    <span class="badge ${c.invoiceProcess == 'Processed' || c.invoiceProcess == 'processed' ? 'badge-processed' : 'badge-in-process'}">
                                        ${c.invoiceProcess}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <p style="color: #888;">No invoices generated yet.</p>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>