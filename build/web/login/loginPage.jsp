<%-- 
    Document   : loginPage
    Created on : Feb 8, 2025, 8:39:39 AM
    Author     : tdinh
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Garage VIP - Login</title>
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            /* Hình nền siêu xe cực ngầu từ Unsplash */
            background: url('https://images.unsplash.com/photo-1603584173870-7f23fdae1b7a?q=80&w=1920&auto=format&fit=crop') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        /* Lớp phủ màu đen mờ để làm nổi bật form */
        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.6);
            z-index: 0;
        }

        /* Khung kính mờ (Glassmorphism) */
        .login-container {
            background: rgba(20, 20, 20, 0.6);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 420px;
            z-index: 1;
            color: #fff;
        }

        h1 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 25px;
            text-align: center;
            letter-spacing: 2px;
            text-transform: uppercase;
            background: linear-gradient(45deg, #ff4b2b, #ff416c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        input[type="text"] {
            width: 100%;
            padding: 15px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            font-size: 15px;
            color: #fff;
            outline: none;
            transition: all 0.3s ease;
        }

        input[type="text"]::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        input[type="text"]:focus {
            border-color: #ff4b2b;
            background: rgba(255, 255, 255, 0.1);
            box-shadow: 0 0 10px rgba(255, 75, 43, 0.2);
        }

        input[type="submit"] {
            padding: 15px;
            background: linear-gradient(45deg, #ff4b2b, #ff416c);
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            margin-top: 5px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 75, 43, 0.4);
        }

        .btn-staff {
            background: linear-gradient(45deg, #1e3c72, #2a5298) !important;
        }

        .btn-staff:hover {
            box-shadow: 0 5px 15px rgba(30, 60, 114, 0.4) !important;
        }

        /* Divider giữa 2 form */
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 25px 0;
            color: rgba(255, 255, 255, 0.4);
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .divider:not(:empty)::before { margin-right: .25em; }
        .divider:not(:empty)::after { margin-left: .25em; }

        .error-msg {
            color: #ff4d4d;
            font-size: 13px;
            text-align: center;
            margin-top: 8px;
            font-weight: normal;
        }

        @media (max-width: 480px) {
            .login-container {
                width: 90%;
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

    <div class="login-container">
        <h1>GARAGE VIP</h1>
        <form action="${pageContext.request.contextPath}/loginCustomerServlet" accept-charset="UTF-8">
            <input type="text" name="name" required placeholder="Customer Name">
            <input type="text" name="phone" required placeholder="Customer Phone">
            <input type="submit" value="Customer Login">  
        </form>
        
        <div class="error-msg">${requestScope.CustomerErr}</div>
        <div class="error-msg">${param.customerTimeOut}</div> 
        
        <div class="divider">Staff Portal</div>
        
        <form action="${pageContext.request.contextPath}/LoginStaffServlet">
            <input type="text" name="txtname" required placeholder="Mechanics Name or Sale Name">
            <input type="submit" class="btn-staff" value="Staff Login">
        </form>

        <div class="error-msg">${requestScope.StaffError}</div>
        <div class="error-msg">${param.timeOut}</div>
    </div>
        
</body>
</html>