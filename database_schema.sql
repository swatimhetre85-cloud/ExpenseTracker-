-- Student Expense Tracker Database Schema
-- MySQL Database for XAMPP/phpMyAdmin
-- Created for NP²Y Diploma Final Year Project

-- Create database
CREATE DATABASE IF NOT EXISTS student_expense_tracker;
USE student_expense_tracker;

-- Users table for authentication
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- Profiles table for user details
CREATE TABLE profiles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    full_name VARCHAR(100),
    living_type ENUM('hostel', 'pg', 'home', 'shared') DEFAULT 'hostel',
    monthly_budget DECIMAL(10,2) DEFAULT 15000.00,
    phone VARCHAR(15),
    emergency_contact VARCHAR(15),
    profile_image VARCHAR(255) DEFAULT 'default-avatar.png',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Wallet table for money sources
CREATE TABLE wallet (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    source ENUM('parents', 'scholarship', 'salary', 'savings', 'other') NOT NULL,
    description TEXT,
    added_date DATE DEFAULT CURRENT_DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Expenses table for tracking spending
CREATE TABLE expenses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    category ENUM('food', 'transport', 'fees', 'rent', 'entertainment', 'shopping', 'medical', 'others') NOT NULL,
    description TEXT,
    expense_date DATE DEFAULT CURRENT_DATE,
    payment_method ENUM('cash', 'card', 'upi', 'bank_transfer') DEFAULT 'cash',
    is_recurring BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Budget alerts table
CREATE TABLE budget_alerts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    alert_type ENUM('budget_exceeded', 'low_balance', 'saving_milestone', 'expense_limit') NOT NULL,
    message TEXT NOT NULL,
    amount DECIMAL(10,2),
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Sessions table for tracking user sessions (optional)
CREATE TABLE user_sessions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    session_token VARCHAR(255) UNIQUE NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP DEFAULT (CURRENT_TIMESTAMP + INTERVAL 24 HOUR),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Indexes for better performance
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_expense_date ON expenses(expense_date);
CREATE INDEX idx_expense_category ON expenses(category);
CREATE INDEX idx_wallet_date ON wallet(added_date);
CREATE INDEX idx_alerts_user_read ON budget_alerts(user_id, is_read);

-- Sample data insertion examples

-- Insert sample user
INSERT INTO users (username, email, password) VALUES
('john_doe', 'john@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeCt1uLjRpJjQhf6'); -- password: 'password123'

-- Insert sample profile
INSERT INTO profiles (user_id, full_name, living_type, monthly_budget, phone) VALUES
(1, 'John Doe', 'hostel', 15000.00, '9876543210');

-- Insert sample wallet entries
INSERT INTO wallet (user_id, amount, source, description) VALUES
(1, 2000.00, 'parents', 'Monthly allowance from parents'),
(1, 5000.00, 'scholarship', 'College scholarship'),
(1, 3000.00, 'savings', 'Personal savings');

-- Insert sample expenses
INSERT INTO expenses (user_id, amount, category, description, expense_date) VALUES
(1, 150.00, 'food', 'Mess fee for the week', '2025-12-27'),
(1, 500.00, 'transport', 'Monthly bus pass', '2025-12-26'),
(1, 2000.00, 'fees', 'College examination fee', '2025-12-25'),
(1, 300.00, 'entertainment', 'Movie tickets', '2025-12-24'),
(1, 450.00, 'shopping', 'Stationery items', '2025-12-23');

-- Insert sample budget alerts
INSERT INTO budget_alerts (user_id, alert_type, message, amount) VALUES
(1, 'saving_milestone', 'Congratulations! You have saved ₹500 this week.', 500.00),
(1, 'budget_exceeded', 'Warning: You have exceeded 75% of your monthly budget.', 11250.00);

-- Useful SELECT queries for dashboard

-- Get user profile information
SELECT u.username, u.email, p.full_name, p.living_type, p.monthly_budget
FROM users u
JOIN profiles p ON u.id = p.user_id
WHERE u.id = 1;

-- Get total money available (wallet balance)
SELECT SUM(amount) as total_balance FROM wallet WHERE user_id = 1;

-- Get total expenses for current month
SELECT SUM(amount) as total_expenses
FROM expenses
WHERE user_id = 1
AND MONTH(expense_date) = MONTH(CURRENT_DATE)
AND YEAR(expense_date) = YEAR(CURRENT_DATE);

-- Get remaining balance
SELECT
    (SELECT SUM(amount) FROM wallet WHERE user_id = 1) -
    (SELECT SUM(amount) FROM expenses WHERE user_id = 1
     AND MONTH(expense_date) = MONTH(CURRENT_DATE)
     AND YEAR(expense_date) = YEAR(CURRENT_DATE)) as remaining_balance;

-- Get expenses by category
SELECT category, SUM(amount) as total_amount, COUNT(*) as transaction_count
FROM expenses
WHERE user_id = 1
AND MONTH(expense_date) = MONTH(CURRENT_DATE)
AND YEAR(expense_date) = YEAR(CURRENT_DATE)
GROUP BY category
ORDER BY total_amount DESC;

-- Get recent transactions
SELECT expense_date, category, description, amount, payment_method
FROM expenses
WHERE user_id = 1
ORDER BY expense_date DESC
LIMIT 10;

-- Get unread alerts
SELECT alert_type, message, amount, created_at
FROM budget_alerts
WHERE user_id = 1 AND is_read = FALSE
ORDER BY created_at DESC;

-- UPDATE queries examples

-- Update user profile
UPDATE profiles
SET full_name = 'John Smith', monthly_budget = 18000.00, updated_at = CURRENT_TIMESTAMP
WHERE user_id = 1;

-- Mark alert as read
UPDATE budget_alerts SET is_read = TRUE WHERE id = 1;

-- Update user last login
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;

-- DELETE queries examples

-- Delete a specific expense
DELETE FROM expenses WHERE id = 1 AND user_id = 1;

-- Clear old sessions (run periodically)
DELETE FROM user_sessions WHERE expires_at < CURRENT_TIMESTAMP;

-- Clear user data on account deletion
DELETE FROM expenses WHERE user_id = 1;
DELETE FROM wallet WHERE user_id = 1;
DELETE FROM budget_alerts WHERE user_id = 1;
DELETE FROM profiles WHERE user_id = 1;
DELETE FROM user_sessions WHERE user_id = 1;
DELETE FROM users WHERE id = 1;

-- Database maintenance queries

-- Get database size
SELECT
    table_name,
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS size_mb
FROM information_schema.tables
WHERE table_schema = 'student_expense_tracker'
ORDER BY size_mb DESC;

-- Backup table structure (run separately for each table)
SHOW CREATE TABLE users;
SHOW CREATE TABLE profiles;
SHOW CREATE TABLE wallet;
SHOW CREATE TABLE expenses;
SHOW CREATE TABLE budget_alerts;
SHOW CREATE TABLE user_sessions;