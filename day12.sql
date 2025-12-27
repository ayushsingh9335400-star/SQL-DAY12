-- FUNCTION--
1.COUNT()
2.SUM()
3.AVG()
4.MAX()
5.MIN()

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(40) NOT NULL,
    category VARCHAR(30),
    price NUMERIC(10,2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5,2)
);

INSERT INTO product (product_name, category, price, quantity, added_date, discount_rate)
VALUES
    ('laptop', 'electronics', 76000, 10, '2020-12-11', 10.00),
    ('phone', 'electronics', 23000, 5, '2023-06-12', 5.00),
    ('headphone', 'accessories', 1500, 7, '2024-07-10', 6.00),
    ('desk', 'furniture', 34000, 3, '2011-04-10', 7.00),
    ('monitor', 'accessories', 15000, 7, '2024-08-10', 8.00),
    ('printer', 'accessories', 1600, 7, '2024-09-10', 9.00);

select * from product;

1.--total Quantity availabel of all product--
SELECT SUM(quantity) AS total_quantity
FROM PRODUCT;

SELECT SUM(quantity) AS quantity_of_ele
FROM product 
WHERE category='electronics' AND price > 10000;

2.--total number of product--
SELECT COUNT(*) AS total_product
from product;

SELECT COUNT(*)AS total_product
FROM product
WHERE product_name LIKE '%phone';

3.--average price of product--
SELECT AVG(price) AS average_price
from product;

4.--MAX  and min price of product--
SELECT MAX(price) AS max_price,
  MIN(price) AS min_price
  FROM product;

