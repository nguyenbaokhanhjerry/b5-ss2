-- Bài 5
-- Liệt kê kịch bản rủi ro
-- 1. Tình trạng nợ (âm tiền)
-- 2. Một khách hàng tạo nhiều ví
-- 3. Không nhập thời gian giao dịch
-- 4. Trạng thái giao dịch không đúng
-- 5. Giao dịch không có ví

CREATE TABLE customer (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR (100) NOT NULL,
    email VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE wallet (
	wallet_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    balance DECIMAL (10, 2) NOT NULL DEFAULT 0 CHECK(balance >= 0),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE transaction_history (
	transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    wallet_id INT NOT NULL,
    type_transaction VARCHAR (15) NOT NULL,
    money DECIMAL (10, 2) NOT NULL CHECK (money > 0),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (wallet_id) REFERENCES wallet(wallet_id)
);