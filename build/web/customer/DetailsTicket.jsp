<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Bảo Dưỡng | Garage VIP</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        .section-card {
            background: white; padding: 25px; border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08); margin-bottom: 30px;
        }
        
        h2 { color: #1e3c72; font-size: 20px; margin-bottom: 20px; display: flex; align-items: center; }
        h2::before { content: ''; width: 4px; height: 20px; background: #ffcc00; margin-right: 10px; border-radius: 2px; }

        .btn-back { display: inline-block; background: #6c757d; color: white; text-decoration: none; padding: 10px 20px; border-radius: 6px; margin-bottom: 20px; font-weight: bold; transition: 0.3s; }
        .btn-back:hover { background: #5a6268; transform: translateX(-5px); }

        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; color: #555; text-transform: uppercase; font-size: 12px; letter-spacing: 1px; }
        tr:hover { background: #fcfcfc; }
        
        .highlight { font-weight: bold; color: #1e3c72; }
        .rate-badge { background: #fff3cd; color: #856404; padding: 4px 12px; border-radius: 15px; font-size: 12px; font-weight: bold; }
    </style>
</head>
<body>
    <jsp:include page="customerDasboard.jsp" />

    <div class="main-content">
        <a class="btn-back" href="${pageContext.request.contextPath}/ServiceCustomerServlet?cusID=${sessionScope.customerLogin.custID}">← Quay lại danh sách vé</a>

        <div class="section-card">
            <h2>Dịch Vụ & Thợ Máy Thực Hiện</h2>
            <table>
                <thead>
                    <tr>
                        <th>Mã Vé</th>
                        <th>Dịch Vụ</th>
                        <th>Thợ Máy</th>
                        <th>Số Giờ</th>
                        <th>Đánh Giá</th>
                        <th>Ghi Chú</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.serviceMechanicDetail}" var="c">
                        <tr>
                            <td><span class="highlight">${c.serviceTicketID}</span></td>
                            <td>Dịch vụ #${c.serviceID}</td>
                            <td>${c.mechanicID}</td>
                            <td>${c.hours} giờ</td>
                            <td><span class="rate-badge">${c.rate}</span></td>
                            <td style="font-style: italic; color: #666;">"${c.comment}"</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="section-card">
            <h2>Thông Tin Khách Hàng</h2>
            <table>
                <thead>
                    <tr>
                        <th>Mã KH</th>
                        <th>Họ Tên</th>
                        <th>Số Điện Thoại</th>
                        <th>Giới Tính</th>
                        <th>Địa Chỉ</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${requestScope.customerDetail}" var="c">
                        <tr>
                            <td>${c.custID}</td>
                            <td class="highlight">${c.custName}</td>
                            <td>${c.phone}</td>
                            <td>${c.sex}</td>
                            <td>${c.cusAddress}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="section-card">
            <h2>Thông Tin Xe Bảo Dưỡng</h2>
            <table>
                <thead>
                    <tr>
                        <th>Mã Xe</th>
                        <th>Số Serial</th>
                        <th>Mẫu Xe (Model)</th>
                        <th>Màu Sắc</th>
                        <th>Năm Sản Xuất</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="cars" items="${requestScope.carDetail}">
                        <tr>
                            <td>${cars.carID}</td>
                            <td>${cars.serialNumber}</td>
                            <td class="highlight">${cars.model}</td>
                            <td>${cars.colour}</td>
                            <td>${cars.year}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>