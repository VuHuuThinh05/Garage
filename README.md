# 🚗 Car Dealership Management System

Hệ thống quản lý đại lý ô tô được xây dựng bằng Java Servlet/JSP theo mô hình MVC.

## 📋 Mô tả

Ứng dụng web quản lý toàn diện hoạt động của đại lý ô tô bao gồm:

- Quản lý xe, khách hàng, phụ tùng
- Quản lý hóa đơn bán hàng
- Quản lý phiếu dịch vụ sửa chữa
- Thống kê doanh thu và báo cáo

## 🛠️ Công nghệ sử dụng

- **Backend:** Java Servlet/JSP
- **Database:** Microsoft SQL Server
- **Frontend:** HTML, CSS, JSTL
- **Build Tool:** Apache Ant
- **IDE:** NetBeans

## 👥 Phân quyền người dùng

| Role             | Chức năng chính                                                                       |
| ---------------- | ------------------------------------------------------------------------------------- |
| **Customer**     | Xem danh sách xe, thêm vào wishlist, xem hóa đơn, xem phiếu dịch vụ, cập nhật profile |
| **Sales Person** | CRUD khách hàng/xe/phụ tùng, tạo hóa đơn, tạo phiếu dịch vụ, xem thống kê             |
| **Mechanic**     | Quản lý dịch vụ sửa chữa, cập nhật phiếu dịch vụ                                      |

## 🗄️ Cấu trúc Database

```
Car_Dealership
├── Cars            - Thông tin xe
├── Customer        - Thông tin khách hàng
├── SalesPerson     - Nhân viên bán hàng
├── Mechanic        - Thợ sửa chữa
├── Service         - Dịch vụ sửa chữa
├── ServiceTicket   - Phiếu dịch vụ
├── ServiceMehanic  - Chi tiết dịch vụ
├── SalesInvoice    - Hóa đơn bán hàng
├── Parts           - Phụ tùng
└── PartsUsed       - Phụ tùng đã sử dụng
```

## 📁 Cấu trúc Project

```
├── src/java/
│   ├── controller/     # Servlet controllers
│   ├── daos/           # Data Access Objects
│   ├── dtos/           # Data Transfer Objects
│   └── utils/          # Database utilities
├── web/
│   ├── customer/       # Trang khách hàng
│   ├── sale/           # Trang nhân viên bán hàng
│   ├── mechanic/       # Trang thợ sửa chữa
│   └── login/          # Trang đăng nhập
└── build.xml           # Ant build file
```

## ⚙️ Cài đặt

### Yêu cầu

- JDK 8+
- Apache Tomcat 9+
- Microsoft SQL Server
- NetBeans IDE (khuyến nghị)

### Các bước cài đặt

1. **Clone repository**

   ```bash
   git clone <repository-url>
   ```

2. **Tạo database**

   - Tạo database tên `Car_Dealership` trên SQL Server
   - Import schema và data

3. **Cấu hình kết nối database**

   Chỉnh sửa file `src/java/utils/DBUtil.java`:

   ```java
   String username = "sa";
   String password = "12345";
   String url = "jdbc:sqlserver://localhost:1433;databaseName=Car_Dealership;encrypt=true;trustServerCertificate=true";
   ```

4. **Build và Deploy**

   - Mở project bằng NetBeans
   - Clean and Build
   - Deploy lên Tomcat

5. **Truy cập ứng dụng**
   ```
   http://localhost:8080/ASSIGNMENT-JOS-16/login/loginPage.jsp
   ```

## 🔐 Đăng nhập

- **Customer:** Nhập tên + số điện thoại
- **Staff (Sales/Mechanic):** Nhập tên → Hệ thống tự phân biệt role

## 📝 License

MIT License

## 👨‍💻 Tác giả

- **Author:** tdinh
