<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Invoice Page</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        h2 { color: #1e3c72; border-bottom: 2px solid #ddd; padding-bottom: 10px; margin-top: 0; }
        
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; }
        th { background: #1e3c72; color: white; text-transform: uppercase; font-size: 14px; }
        tr:hover { background: #f8f9fa; }
        
        .status-badge { background: #ffc107; color: #000; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .status-processed { background: #28a745; color: white; }
        
        .btn-detail { background: #17a2b8; color: white; text-decoration: none; padding: 8px 12px; border-radius: 5px; font-size: 13px; font-weight: bold; transition: 0.3s; }
        .btn-detail:hover { background: #138496; }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp"/>

    <div class="main-content">
        <h2>My Invoices</h2>
        <table>
            <tr>
                <th>Invoice ID</th>
                <th>Invoice Date</th>
                <th>Sale ID</th>
                <th>Car ID</th>
                <th>Process Status</th>
                <th>Action</th>
            </tr>
            <c:forEach var="c" items="${requestScope.invoiceList}">
                <tr>
                    <td><strong>${c.invoiceID}</strong></td>
                    <td>${c.invoiceDate}</td>
                    <td>${c.salesID}</td>
                    <td>${c.carID}</td>
                    <td>
                        <span class="status-badge ${c.invoiceProcess == 'processed' ? 'status-processed' : ''}">
                            ${c.invoiceProcess}
                        </span>
                    </td>
                    <td><a class="btn-detail" href="${pageContext.request.contextPath}/InvoiceDetailServlet?saleID=${c.salesID}">View Detail</a></td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>