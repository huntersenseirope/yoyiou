-- =================================================================
-- ====================================================================

-- 1. Drop the database
DROP DATABASE IF EXISTS stock_trading_db;
CREATE DATABASE stock_trading_db;
USE stock_trading_db;

-- 2. Create Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cash_balance DECIMAL(15, 2) DEFAULT 10000.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create Stocks Table
CREATE TABLE stocks (
    stock_id INT AUTO_INCREMENT PRIMARY KEY,
    ticker VARCHAR(10) NOT NULL UNIQUE,
    company_name VARCHAR(100) NOT NULL,
    current_price DECIMAL(10, 2) NOT NULL,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 4. Create Transactions Table (with total_amount included explicitly)
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    stock_id INT NOT NULL,
    transaction_type ENUM('BUY', 'SELL') NOT NULL,
    shares INT NOT NULL,
    price_per_share DECIMAL(10, 2) NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id) ON DELETE CASCADE
);

-- 5. Create Portfolio Table
CREATE TABLE portfolio (
    portfolio_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    stock_id INT NOT NULL,
    shares_owned INT NOT NULL,
    average_buy_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_stock (user_id, stock_id)
);

-- ====================================================================
-- INSERT DATA
-- ====================================================================

-- Insert Users
INSERT INTO users (username, email, cash_balance) VALUES 
('stephen_munene', 'stephen@econ.com', 75000.00),
('dominic_trader', 'dominic@trade.com', 40000.00),
('sarah_investor', 'sarah@fintech.com', 120000.00),
('alex_data', 'alex@analytics.com', 100000.00);

-- Insert Stocks
INSERT INTO stocks (ticker, company_name, current_price) VALUES 
('AAPL', 'Apple Inc.', 185.50),
('TSLA', 'Tesla Inc.', 240.20),
('MSFT', 'Microsoft Corp.', 420.10),
('AMZN', 'Amazon.com Inc.', 180.25),
('SCOM', 'Safaricom PLC', 15.30),
('GOOGL', 'Alphabet Inc. (Google)', 175.80),
('NVDA', 'NVIDIA Corporation', 950.40);

-- Insert Transactions
INSERT INTO transactions (user_id, stock_id, transaction_type, shares, price_per_share, total_amount) VALUES 
(1, 1, 'BUY', 50, 180.00, 9000.00),
(1, 3, 'BUY', 20, 410.00, 8200.00),
(2, 2, 'BUY', 100, 235.00, 23500.00),
(2, 5, 'BUY', 2000, 14.80, 29600.00),
(3, 4, 'BUY', 150, 175.00, 26250.00),
(1, 7, 'BUY', 10, 950.40, 9504.00),
(2, 6, 'BUY', 5, 175.80, 879.00),
(1, 1, 'SELL', 5, 185.50, 927.50);

-- Insert Portfolio Holdings
INSERT INTO portfolio (user_id, stock_id, shares_owned, average_buy_price) VALUES 
(1, 1, 45, 180.00),
(1, 3, 20, 410.00),
(1, 7, 10, 950.40),
(2, 2, 100, 235.00),
(2, 5, 2000, 14.80),
(2, 6, 5, 175.80),
(3, 4, 150, 175.00);


SELECT * FROM users;
SELECT * FROM stocks;
SELECT * FROM transactions;
SELECT * FROM portfolio;

-- detailed portfolio evaluation and profit/loss-calculates how much each user originally invested versus what their stocks are worth right now based on live market prices, instantly showing their profit or loss.

SELECT
u.username,
s.ticker,
s.company_name,
p.shares_owned,
p.average_buy_price AS buy_price,
s.current_price AS live_market_price,
(p.shares_owned * p.average_buy_price) AS total_invested_cost,
(p.shares_owned * s.current_price)  AS current_market_value,
((p.shares_owned * s.current_price) - (p.shares_owned * p.average_buy_price)) AS unrealized_profit
FROM portfolio p
JOIN users u ON p.user_id = u.user_id
JOIN stocks s ON p.stock_id = s.stock_id;

-- executive summary dashboard (total net worth) - combines each trader's available cash balance with the total market value of their equity holdings to calculate their overall net worth on the platform.

SELECT 
    u.username,
    u.cash_balance,
    COALESCE(eq.equity_value, 0) AS equity_portfolio_value,
    (u.cash_balance + COALESCE(eq.equity_value, 0)) AS total_net_worth
FROM users u
LEFT JOIN (
    SELECT 
        p.user_id,
        SUM(p.shares_owned * s.current_price) AS equity_value
    FROM portfolio p
    JOIN stocks s ON p.stock_id = s.stock_id
    GROUP BY p.user_id
) eq ON u.user_id = eq.user_id;
