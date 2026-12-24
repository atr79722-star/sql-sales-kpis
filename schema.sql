-- إنشاء جدول المبيعات
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    category VARCHAR(50),
    region VARCHAR(50),
    revenue DECIMAL(10, 2),
    status VARCHAR(20)
);

-- إدخال بيانات تجريبية
INSERT INTO sales (order_id, order_date, customer_id, category, region, revenue, status) VALUES
(101, '2026-01-05', 'C001', 'Electronics', 'Riyadh', 1200.00, 'Completed'),
(102, '2026-01-12', 'C002', 'Clothing', 'Jeddah', 350.00, 'Completed'),
(103, '2026-01-18', 'C001', 'Electronics', 'Riyadh', 800.00, 'Cancelled'),
(104, '2026-02-03', 'C003', 'Home', 'Abha', 600.00, 'Completed'),
(105, '2026-02-14', 'C002', 'Electronics', 'Jeddah', 1500.00, 'Completed'),
(106, '2026-02-22', 'C004', 'Clothing', 'Riyadh', 200.00, 'Returned'),
(107, '2026-03-01', 'C003', 'Electronics', 'Abha', 950.00, 'Completed'),
(108, '2026-03-10', 'C005', 'Home', 'Dammam', 450.00, 'Completed'),
(109, '2026-03-15', 'C001', 'Clothing', 'Riyadh', 400.00, 'Completed'),
(110, '2026-03-20', 'C004', 'Electronics', 'Riyadh', 2100.00, 'Completed');