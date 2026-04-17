<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Thông Tin Nhân Viên | Garage VIP</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .profile-container {
            background: white; padding: 40px; border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); max-width: 800px;
        }
        
        h2 { color: #1e3c72; margin-bottom: 30px; border-bottom: 2px solid #f0f0f0; padding-bottom: 15px; }
        
        .info-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 25px; text-align: left; }
        .info-item { border-bottom: 1px solid #f9f9f9; padding-bottom: 10px; }
        .info-label { font-size: 12px; color: #999; text-transform: uppercase; font-weight: bold; margin-bottom: 5px; }
        .info-value { font-size: 16px; color: #333; font-weight: 500; }

        .btn-back { display: inline-block; background: #1e3c72; color: white; text-decoration: none; padding: 10px 25px; border-radius: 8px; margin-bottom: 25px; font-weight: 600; }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp"/>

    <div class="main-content">
        <a class="btn-back" href="${pageContext.request.contextPath}/ShowInvoiceServlet?custID=${sessionScope.customerLogin.custID}">← Quay lại hóa đơn</a>
        
        <div class="profile-container">
            <h2>Hồ Sơ Nhân Viên Bán Hàng</h2>
            <c:forEach var="c" items="${requestScope.personDetail}">
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">Mã Nhân Viên</div>
                        <div class="info-value">#${c.salesID}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Họ và Tên</div>
                        <div class="info-value" style="color: #1e3c72; font-size: 20px;">${c.salesName}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Ngày Sinh</div>
                        <div class="info-value">${c.birthday}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Giới Tính</div>
                        <div class="info-value">${c.sex}</div>
                    </div>
                    <div class="info-item" style="grid-column: span 2;">
                        <div class="info-label">Địa Chỉ Làm Việc</div>
                        <div class="info-value">${c.salesAddress}</div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>