CREATE database IT202SS3_db;

use IT202SS3_db;

CREATE TABLE PRODUCTS (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Size VARCHAR(5),
    Price DECIMAL(10,2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Size, Price) 
VALUES
	('P01', 'Áo sơ mi trắng', 'L', 250000),
	('P02', 'Quần Jean xanh', 'M', 450000),
	('P03', 'Áo thun Basic', 'XL', 150000),
	('P04', 'Áo hoodie', NULL, -200000), -- lỗi
	('P05', 'Áo khoác denim', 'L', 600000),
	('P06', 'Váy hoa', 'S', 300000),
	('P07', 'Áo polo', 'M', 280000),
	('P08', 'Quần short', 'L', 200000),
	('P09', 'Áo len', NULL, 350000), -- NULL size
	('P10', 'Áo blazer', 'M', 800000),
	('P11', 'Quần tây', 'L', 500000),
	('P12', 'Áo thun in hình', 'XL', 180000),
	('P13', 'Áo croptop', 'S', 220000),
	('P14', 'Quần jogger', 'M', 320000),
	('P15', 'Áo cardigan', NULL, 400000), -- NULL size
	('P16', 'Áo sơ mi đen', 'L', 270000),
	('P17', 'Quần kaki', 'M', -150000), -- lỗi
	('P18', 'Áo tanktop', 'S', 120000),
	('P19', 'Áo hoodie zip', 'XL', 550000),
	('P20', 'Áo gió', 'L', 650000);
    
-- Giảm giá P02 còn 400000
UPDATE PRODUCTS
SET Price = 400000
WHERE ProductID = 'P02';

-- Tăng toàn bộ giá lên 10%
UPDATE PRODUCTS
SET Price = Price * 1.1;

-- Xóa sản phẩm P03
DELETE FROM PRODUCTS
WHERE ProductID = 'P03';

-- Xóa dữ liệu lỗi (Size NULL hoặc Price âm)
DELETE FROM PRODUCTS
WHERE Size IS NULL
	OR Price < 0;
    
-- Xem toàn bộ sản phẩm
SELECT * FROM PRODUCTS;

-- In nhãn sản phẩm (Tên + Size)
SELECT ProductName, Size FROM PRODUCTS;

-- Tìm sản phẩm giá > 300000
SELECT * FROM PRODUCTS
WHERE Price > 300000;