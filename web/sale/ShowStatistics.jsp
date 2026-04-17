<%-- 
    Document   : ShowStatistics
    Created on : Mar 7, 2025, 8:38:05 PM
    Author     : Kay
--%>


<%@page language="java" contentType="text/html; charset=UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Statistics Options</title>
        <style>
            /* Tổng thể */
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F4F4;
                color: #333;
                margin: 0;
                padding: 0;
                text-align: center;
            }

            /* Tiêu đề */
            h2, h3 {
                color: #2C3E50;
            }

            /* Form */
            form {
                background: white;
                padding: 20px;
                margin: 20px auto;
                border-radius: 8px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                width: 50%;
                text-align: left;
            }

            form input, form select {
                width: calc(100% - 22px);
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            form input[type="submit"] {
                background: #2C3E50;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
            }

            form input[type="submit"]:hover {
                background: #4CA1AF;
            }

            /* Bảng */
            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                background: white;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            }

            table th, table td {
                padding: 10px;
                border: 1px solid #ccc;
                text-align: center;
            }

            table th {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                color: white;
            }

            /* Thanh điều hướng */
            .navbar {
                background: linear-gradient(135deg, #2C3E50, #4CA1AF);
                padding: 15px;
                border-radius: 8px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
                display: flex;
                justify-content: center;
                gap: 20px;
            }

            .navbar a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                font-weight: bold;
                padding: 10px 15px;
                border-radius: 5px;
                transition: 0.3s;
            }

            .navbar a:hover {
                background: rgba(255, 255, 255, 0.2);
                color: #ffcc00;
            }

/*            search*/
            .submit-container {
                display: flex;
                justify-content: center;
                margin-top: 10px;
            }

            /* Nút submit */
            form input[type="submit"] {
                background: #4CA1AF;
                color: white;
                border: none;
                cursor: pointer;
                transition: 0.3s;
                padding: 10px;
                width: 20%;
                text-align: center;
            }

        </style>

    </head>
    <body>
        <jsp:include page="saleDashBoard.jsp"/>

        <h3>${requestScope.error}</h3>
        <h1>Statistics Total</h1>
        <form action="${pageContext.request.contextPath}/StatisticsServlet" method="POST">
            <label for="statisticsOption">Choose Option:</label>
            <select id="statisticsOption" name="option">
                <option value="carsSoldByYear" ${param.option == 'carsSoldByYear' ? 'selected="selected"' : ''}>Statistics of cars sold by year</option>
                <option value="salesRevenueByYear" ${param.option == 'salesRevenueByYear' ? 'selected="selected"' : ''}>Statistics of car sales revenue by year</option>
                <option value="bestSellingModels" ${param.option == 'bestSellingModels' ? 'selected="selected"' : ''}>Statistics of best-selling car models</option>
                <option value="bestUsedParts" ${param.option == 'bestUsedParts' ? 'selected="selected"' : ''}>Statistics of best used parts</option>
                <option value="topMechanics" ${param.option == 'topMechanics' ? 'selected="selected"' : ''}>Find the 3 mechanics assigned to the most repairs</option>
            </select>

            <div class="submit-container">
                <input type="submit" value="Search">
            </div>
        </form>

        <!--    Statistics of cars sold by year [1]-->

        <c:choose>

            <c:when test="${empty requestScope.carsSoldByYear}">

            </c:when>

            <c:otherwise>
                <h1>Statistics of cars sold by year </h1>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Year</th>
                            <th>Total Cars Sold</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${carsSoldByYear}">
                            <tr>
                                <td>${c.saleYear}</td>
                                <td>${c.carsSold}</td>
                            </tr>
                        </c:forEach>


                    </tbody>
                </table>
            </c:otherwise>




        </c:choose>

        <!--              Statistics of car sales revenue by year[2]-->
        <c:choose>

            <c:when test="${empty salesRevenueByYear}">


            </c:when>

            <c:otherwise>
                <h1>Statistics of car sales revenue by year </h1>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Year</th>
                            <th>Total Revenue</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${salesRevenueByYear}">
                            <tr>
                                <td>${c.saleYear}</td>
                                <td>${c.totalRevenue}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>

        </c:choose>


        <!--                        Statistics of best-selling car models[2]-->
        <c:choose>
            <c:when test="${empty bestSellingModels}">

            </c:when>

            <c:otherwise>
                <h1>Statistics of best-selling car models</h1>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Car Model</th>
                            <th>Cars Sold</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${bestSellingModels}">
                            <tr>
                                <td>${c.carModel}</td>
                                <td>${c.carsSold}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </c:otherwise>
        </c:choose>

        <!--                    Find the 3 mechanics assigned to the most repairs-->
        <c:choose>
            <c:when test="${empty bestUsedParts}">

            </c:when>

            <c:otherwise>

                <h1>Statistics of best used parts</h1>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Part ID</th>
                            <th>Part Name</th>
                            <th>Total Used</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${bestUsedParts}">
                            <tr>
                                <td>${c.partID}</td>
                                <td>${c.partName}</td>
                                <td>${c.totalUsed}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </c:otherwise>
        </c:choose>





        <c:choose>
            <c:when test="${empty topMechanics}">

            </c:when>

            <c:otherwise>

                <h1>TOP 3 mechanics assigned to the most repairs</h1>
                <table border="1px">
                    <thead>
                        <tr>
                            <th>Mechanic ID</th>
                            <th>Mechanic Name</th>
                            <th>Number of Repairs</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="stat" items="${topMechanics}">
                            <tr>
                                <td>${stat.mechanicID}</td>
                                <td>${stat.mechanicName}</td>
                                <td>${stat.repairCount}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </c:otherwise>
        </c:choose>




    </body>
</html>



