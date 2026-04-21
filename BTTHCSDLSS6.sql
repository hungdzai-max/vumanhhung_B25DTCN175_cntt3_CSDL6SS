drop database baitap;
create database baitap;
use baitap;
-- Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- Câu 1: Liệt kê danh sách các bài viết kèm theo tên danh mục của chúng. 
-- Chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
 select 
 p.post_id,
 p.title, 
 pc.name
 from posts p
 inner join categories pc
 on p.cat_id = pc.category_id;

  select 
 p.post_id,
 p.title, 
 pc.name
 from posts p
 left join  categories pc
 on p.cat_id = pc.category_id;

  select 
 p.post_id,
 p.title, 
 pc.name,
pc.category_id
 from posts p
 right join categories pc
 on p.cat_id = pc.category_id;