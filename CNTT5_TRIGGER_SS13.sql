-- Có 1 bảng users 1 bảng profiles 
-- Khi mà đăng ký thì profile cũng phải được tạo

-- 1. users (id, full_name, username, password)
-- 2. profiles (id, user_id, phone, email, address)

CREATE DATABASE trigger_ss13;
USE trigger_ss13;

CREATE TABLE users(
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255),
    username VARCHAR(255),
    password VARCHAR(255)
);

CREATE TABLE profiles(
	id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE,
    phone VARCHAR(10),
    email VARCHAR(100),
    address VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Khi mà đăng ký người dùng thì 
-- profile cũng phải được tạo
-- Sử dụng trigger insert after
DELIMITER //
CREATE TRIGGER tg_insert_new_user
AFTER INSERT
ON users FOR EACH ROW
BEGIN
	INSERT INTO profiles (user_id) VALUES (NEW.id);
END //

-- kịch hoạt trigger (chèn users)
INSERT INTO users (full_name, username, password) VALUES 
('Hà Bích Ngọc','ngoc@vip.com','123456');


-- Khi xoá người dùng thì xoá luôn profile
DELIMITER //
CREATE TRIGGER tg_delete_user
BEFORE DELETE
ON users FOR EACH ROW
BEGIN
	DELETE FROM profiles WHERE user_id = OLD.id;
END //

-- Câu xoá kích hoạt trigger
DELETE FROM users WHERE id = 1;