# App Food Database

Bài tập thực hành tạo database MySQL cho ứng dụng đặt đồ ăn - Khóa Node.js 52

## Giới thiệu

Database đơn giản để quản lý:
- Người dùng
- Nhà hàng 
- Món ăn
- Đơn hàng
- Like & Rating

## Cài đặt

1. Mở MySQL Workbench
2. Copy nội dung file `app_food.sql` và chạy
3. Done!

## Cấu trúc

Có 8 bảng:
- `user` - Thông tin người dùng
- `restaurant` - Danh sách nhà hàng
- `food_type` - Loại món ăn (món chính, phụ, tráng miệng, đồ uống)
- `food` - Chi tiết món ăn
- `sub_food` - Món ăn kèm theo (thêm trứng, thêm quẩy...)
- `order` - Đơn hàng
- `like_res` - Like nhà hàng
- `rate_res` - Đánh giá nhà hàng

## Queries có sẵn

File SQL đã có sẵn một số query ví dụ:
- Tìm 5 người like nhiều nhất
- Tìm 2 nhà hàng được like nhiều nhất  
- Tìm người đặt hàng nhiều nhất
- Tìm người dùng không hoạt động

---

*Bài tập từ CyberSoft Academy*