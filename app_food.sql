CREATE DATABASE app_food;
USE app_food;
--Bảng user
CREATE TABLE user (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255),
    email VARCHAR(255),
    password VARCHAR(255)
);
-- Bảng restaurant
CREATE TABLE restaurant (
    res_id INT PRIMARY KEY AUTO_INCREMENT,
    res_name VARCHAR(255),
    image VARCHAR(255),
    `desc` VARCHAR(255)
);
-- Bảng food_type
CREATE TABLE food_type (
    type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(255)
);
-- Bảng food
CREATE TABLE food (
    food_id INT PRIMARY KEY AUTO_INCREMENT,
    food_name VARCHAR(255),
    image VARCHAR(255),
    price FLOAT,
    `desc` VARCHAR(255),
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);
-- Bảng sub_food
CREATE TABLE sub_food (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_name VARCHAR(255),
    sub_price FLOAT,
    food_id INT,
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
-- Bảng order
CREATE TABLE `order` (
    user_id INT,
    food_id INT,
    amount INT,
    code VARCHAR(255),
    arr_sub_id VARCHAR(255),
    PRIMARY KEY (user_id, food_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
-- Bảng like_res
CREATE TABLE like_res (
    user_id INT,
    res_id INT,
    date_like DATETIME,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
-- Bảng rate_res
CREATE TABLE rate_res (
    user_id INT,
    res_id INT,
    amount INT,
    date_rate DATETIME,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);

-- Chèn dữ liệu vào bảng user
INSERT INTO user (full_name, email, password) VALUES
('Nguyễn Văn An', 'an.nguyen@example.com', 'password123'),
('Trần Thị Bình', 'binh.tran@example.com', 'password456'),
('Lê Văn Cường', 'cuong.le@example.com', 'password789'),
('Phạm Thị Dung', 'dung.pham@example.com', 'password101'),
('Hoàng Văn Em', 'em.hoang@example.com', 'password112');

-- Chèn dữ liệu vào bảng restaurant
INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Nhà Hàng A', 'image_a.jpg', 'Chuyên các món Á'),
('Nhà Hàng B', 'image_b.jpg', 'Phục vụ các món Âu'),
('Nhà Hàng C', 'image_c.jpg', 'Đặc sản miền Trung');

-- Chèn dữ liệu vào bảng food_type
INSERT INTO food_type (type_name) VALUES
('Món chính'),
('Món phụ'),
('Tráng miệng'),
('Đồ uống');

-- Chèn dữ liệu vào bảng food
INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Phở Bò', 'pho.jpg', 50000, 'Phở bò tái lăn', 1),
('Bún Chả', 'buncha.jpg', 45000, 'Bún chả Hà Nội', 1),
('Nem Rán', 'nemran.jpg', 30000, 'Nem rán giòn', 2),
('Chè Sen', 'chesen.jpg', 25000, 'Chè sen long nhãn', 3),
('Coca Cola', 'coca.jpg', 15000, 'Nước ngọt có ga', 4);

-- Chèn dữ liệu vào bảng sub_food
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Thêm trứng', 5000, 1),
('Thêm quẩy', 5000, 1),
('Thêm nem', 10000, 2);

-- Chèn dữ liệu vào bảng `order`
INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'CODE01', '[1,2]'),
(1, 3, 1, 'CODE01', '[]'),
(2, 2, 1, 'CODE02', '[3]'),
(3, 1, 1, 'CODE03', '[]'),
(1, 2, 3, 'CODE04', '[3]');


-- Chèn dữ liệu vào bảng like_res
INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, '2022-10-20 10:00:00'),
(1, 2, '2022-10-21 11:00:00'),
(2, 1, '2022-10-21 12:00:00'),
(3, 1, '2022-10-22 09:00:00'),
(3, 2, '2022-10-22 14:00:00'),
(4, 3, '2022-10-23 18:00:00');

-- Chèn dữ liệu vào bảng rate_res
INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, '2022-10-20 10:05:00'),
(2, 1, 4, '2022-10-21 12:05:00'),
(3, 2, 5, '2022-10-22 14:05:00');


-- Tìm 5 người like hàng nhiều nhất
SELECT u.user_id, u.full_name, COUNT(lr.res_id) AS like_count
FROM user u
JOIN like_res lr ON u.user_id = lr.user_id
GROUP BY u.user_id, u.full_name
ORDER BY like_count DESC
LIMIT 5;
-- Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT r.res_id, r.res_name, COUNT(lr.user_id) AS like_count
FROM restaurant r
JOIN like_res lr ON r.res_id = lr.res_id
GROUP BY r.res_id, r.res_name
ORDER BY like_count DESC
LIMIT 2;

--Tìm người đã đặt hàng nhiều nhất
SELECT u.user_id, u.full_name, COUNT(*) AS order_count
FROM user u
JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY order_count DESC
LIMIT 1;


-- Tìm người dùng không hoạt động trong hệ thống
SELECT u.user_id, u.full_name
FROM user u
LEFT JOIN `order` o ON u.user_id = o.user_id
LEFT JOIN like_res lr ON u.user_id = lr.user_id
LEFT JOIN rate_res rr ON u.user_id = rr.user_id
WHERE o.user_id IS NULL AND lr.user_id IS NULL AND rr.user_id IS NULL;