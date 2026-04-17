<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <style>
        /* ========================================= */
        /* 1. CSS CHO THANH SIDEBAR                  */
        /* ========================================= */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 260px;
            height: 100vh;
            background: linear-gradient(180deg, #1e3c72 0%, #2a5298 100%);
            box-shadow: 4px 0 15px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            color: white;
            z-index: 1000;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .sidebar-header {
            padding: 30px 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .sidebar-header h2 {
            margin: 0;
            font-size: 22px;
            letter-spacing: 1px;
            color: #ffcc00;
        }

        .sidebar-header p {
            margin: 10px 0 0;
            font-size: 14px;
            color: #e0e0e0;
        }

        .nav-links {
            display: flex;
            flex-direction: column;
            padding: 20px 0;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            padding: 15px 25px;
            font-size: 15px;
            font-weight: 500;
            border-left: 4px solid transparent;
            transition: all 0.3s ease;
        }

        .nav-links a:hover {
            background: rgba(255, 255, 255, 0.1);
            border-left: 4px solid #ffcc00;
            color: #ffcc00;
        }

        .logout-box {
            margin-top: auto;
            margin-bottom: 30px;
        }

        .logout-box a {
            color: #ff4d4d;
        }

        .logout-box a:hover {
            background: rgba(255, 77, 77, 0.1);
            border-left: 4px solid #ff4d4d;
            color: #ff4d4d;
        }

        /* ========================================= */
        /* 2. CSS CHO MÀN HÌNH CHÀO MỪNG PORSCHE     */
        /* ========================================= */
        #welcome-splash {
            position: fixed;
            top: 0; 
            left: 260px; /* Thụt vào nhường chỗ cho Sidebar */
            width: calc(100% - 260px); 
            height: 100vh;
            z-index: 0;
            
            /* DÙNG ĐÚNG 1 ẢNH PORSCHE LÀM NỀN TRÀN VIỀN */
            background: url('${pageContext.request.contextPath}/images/porcher.avif') no-repeat center center;
            background-size: cover;
        }
        
        /* Lớp phủ màu đen mờ (opacity 0.6) để chữ nổi bật lên trên ảnh xe */
        #welcome-splash::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.6); 
            z-index: 1;
        }
        
        .splash-content {
            position: relative; 
            z-index: 2; /* Ép phần chữ nổi lên trên lớp phủ đen */
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .splash-content h1 { 
            font-size: 55px; 
            color: #ffcc00; 
            margin: 0 0 10px 0; 
            letter-spacing: 4px; 
            text-shadow: 2px 2px 10px rgba(0,0,0,0.8); /* Đổ bóng chữ */
        }
        
        .splash-content p { 
            font-size: 20px; 
            color: #fff; 
            margin: 0;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.8);
        }
    </style>
</head>
<body>
    <c:choose>
        <c:when test="${empty sessionScope.customerLogin}">
            <c:redirect url="../login/loginPage.jsp?customerTimeOut=You Must Login First !!!"/>
        </c:when>
        <c:otherwise>
            <div class="sidebar">
                <div class="sidebar-header">
                    <h2>GARAGE VIP</h2>
                    <p>Welcome, <b>${customerLogin.custName}</b></p>
                </div>
                <div class="nav-links">
                    <a href="${pageContext.request.contextPath}/ListCarsServlet">Show List Cars</a>
                    <a href="${pageContext.request.contextPath}/ServiceCustomerServlet?cusID=${sessionScope.customerLogin.custID}">Service Tickets</a>
                    <a href="${pageContext.request.contextPath}/ShowInvoiceServlet?custID=${sessionScope.customerLogin.custID}">Customer Invoices</a>
                    <a href="${pageContext.request.contextPath}/ShowWishlistServlet">My Wishlist</a>
                    <a href="${pageContext.request.contextPath}/ChangeProfileServlet?custID=${sessionScope.customerLogin.custID}">Change Profile</a>
                </div>
                <div class="nav-links logout-box">
                    <a href="${pageContext.request.contextPath}/logOutServlet">Logout</a>
                </div>
            </div>

            <div id="welcome-splash" style="display: none;">
                <div class="splash-content">
                    <h1>WELCOME TO GARAGE VIP</h1>
                    <p>Hello <b>${customerLogin.custName}</b>, select an option from the menu to start exploring.</p>
                </div>
            </div>

            <script>
                document.addEventListener("DOMContentLoaded", function() {
                    // Nếu không có nội dung bảng (main-content), bật màn hình Porsche lên
                    if (!document.querySelector('.main-content')) {
                        document.getElementById('welcome-splash').style.display = 'block';
                    }
                });
            </script>
        </c:otherwise>
    </c:choose>
</body>
</html>