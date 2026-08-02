# LIGHTSTORE V2 - TÀI LIỆU DỰ ÁN

## 1. TỔNG QUAN DỰ ÁN

**Tên dự án:** LightStore V2 (DecorLamp)
**Loại ứng dụng:** Web Application - Cửa hàng bán đèn trang trí trực tuyến
**Công nghệ:** Java EE (Jakarta Servlet + JSP), MySQL, GlassFish/Tomcat
**Kiến trúc:** MVC (Model - View - Controller)
**Build tool:** Apache Ant (NetBeans project)
**Database:** MySQL - schema `decorlampdb`

---

## 2. CẤU TRÚC THƯ MỤC

```
LightStoreV2-master/
├── src/
│   ├── conf/
│   │   └── MANIFEST.MF
│   └── java/
│       ├── controller/        # Servlet (Controller layer)
│       ├── dao/               # Data Access Objects (DB layer)
│       ├── model/             # POJO / Entity classes
│       └── utils/             # Tiện ích (DB, AI Service)
├── web/
│   ├── WEB-INF/
│   │   └── glassfish-web.xml
│   ├── admin/                 # JSP trang quản trị
│   ├── images/                # Ảnh tĩnh
│   ├── style.css              # CSS chính
│   └── *.jsp                  # JSP trang người dùng
├── build/                     # Output build
├── dist/
│   └── LightStore.war         # File deploy
├── nbproject/                 # Cấu hình NetBeans
└── build.xml                  # Ant build script
```

---

## 3. CƠ SỞ DỮ LIỆU

**Database name:** `decorlampdb`
**Driver:** `com.mysql.cj.jdbc.Driver`
**URL:** `jdbc:mysql://localhost:3306/decorlampdb`
**User:** `root` / **Pass:** _(rỗng)_

### Các bảng chính:

| Bảng | Mô tả | Các cột chính |
|------|-------|---------------|
| `users` | Tài khoản người dùng | id, full_name, email, password (BCrypt), role (admin/user), phone, address |
| `products` | Sản phẩm đèn | id, name, image, price, description, tag (new/bestseller/sale), category_id |
| `categories` | Danh mục sản phẩm | id, name |
| `orders` | Đơn hàng | id, user_id, name, phone, address, note, total, status, created_at |
| `order_items` | Chi tiết đơn hàng | id, order_id, product_id, quantity, price |
| `contacts` | Tin nhắn liên hệ | id, name, email, message |

---

## 4. TẦNG MODEL (src/java/model/)

### 4.1 User.java
Đại diện tài khoản người dùng.

| Thuộc tính | Kiểu | Mô tả |
|-----------|------|-------|
| id | int | Khóa chính |
| fullName | String | Họ tên |
| email | String | Email (dùng để đăng nhập) |
| password | String | Mật khẩu đã hash BCrypt |
| role | String | `"admin"` hoặc `"user"` |
| phone | String | Số điện thoại |
| address | String | Địa chỉ |

### 4.2 Product.java
Đại diện sản phẩm đèn trang trí.

| Thuộc tính | Kiểu | Mô tả |
|-----------|------|-------|
| id | int | Khóa chính |
| name | String | Tên sản phẩm |
| image | String | Đường dẫn ảnh |
| price | double | Giá bán |
| description | String | Mô tả chi tiết |
| tag | String | Nhãn: `new`, `bestseller`, `sale` |
| categoryId | int | FK → categories.id |

### 4.3 Category.java
Danh mục sản phẩm.

| Thuộc tính | Kiểu | Mô tả |
|-----------|------|-------|
| id | int | Khóa chính |
| name | String | Tên danh mục |

### 4.4 Order.java
Đơn hàng của khách.

| Thuộc tính | Kiểu | Mô tả |
|-----------|------|-------|
| id | int | Khóa chính |
| userId | int | FK → users.id |
| customerName | String | Tên người nhận |
| phone | String | SĐT giao hàng |
| address | String | Địa chỉ giao hàng |
| note | String | Ghi chú đơn hàng |
| total | double | Tổng tiền |
| status | String | Trạng thái (hiện tại bị comment) |
| orderDate | Date | Ngày đặt hàng |
| items | List\<OrderItem\> | Danh sách sản phẩm trong đơn |

### 4.5 OrderItem.java
Chi tiết từng sản phẩm trong đơn hàng.

| Thuộc tính | Kiểu | Mô tả |
|-----------|------|-------|
| id | int | Khóa chính |
| orderId | int | FK → orders.id |
| productId | int | FK → products.id |
| productName | String | Tên sản phẩm (snapshot) |
| quantity | int | Số lượng |
| price | double | Giá tại thời điểm mua |
