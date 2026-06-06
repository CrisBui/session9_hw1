CREATE TABLE orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC CHECK ( total_amount > 0 )

);
INSERT INTO orders (customer_id, order_date, total_amount)
SELECT
    floor(random() * 2000 + 1)::INT AS customer_id,               -- Sinh ngẫu nhiên mã khách hàng từ 1 đến 2000
    '2025-01-01'::DATE + (random() * 500)::INT AS order_date,      -- Sinh ngày ngẫu nhiên trong khoảng 500 ngày tính từ năm 2025 đến 2026
    ROUND((random() * 9990 + 10)::NUMERIC, 2) AS total_amount      -- Giá trị đơn hàng ngẫu nhiên từ 10.00 đến 10,000.00 (Luôn luôn > 0)
FROM generate_series(1, 20000) AS gs;
EXPLAIN ANALYSE (SELECT * FROM orders WHERE orders.customer_id = 1000);
CREATE INDEX idx_order_customer_id ON orders(customer_id);

DROP INDEX idx_order_customer_id;

/*
Trước khi có index:
  Buffers: shared hit=23
Planning Time: 1.132 ms
Execution Time: 0.759 ms
Sau khi có index:
        Buffers: shared hit=2
Planning Time: 0.106 ms
Execution Time: 0.063 ms
*/
