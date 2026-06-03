/* =========================================================
   SQL DATA ANALYST INTERVIEW PRACTICE FILE
   (WITH DETAILED LAYMAN EXPLANATIONS)
   ========================================================= */


/* =========================================================
   TABLE CREATION
   =========================================================
   We create four tables to simulate a small e-commerce system.

   customers    → who the users are
   orders       → what they purchased and how much they paid
   products     → list of products with category and price
   order_items  → which products belong to which order
*/

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


/* =========================================================
   INSERT DATA (FROM CSV FILES)
   =========================================================
   We insert sample data so that queries can be tested.
   This mimics loading CSV data into database tables.
*/

INSERT INTO customers VALUES
(1,'Alice','New York','2022-01-10'),
(2,'Bob','Los Angeles','2022-02-15'),
(3,'Charlie','New York','2022-03-12'),
(4,'David','Chicago','2022-01-20'),
(5,'Eva','Los Angeles','2022-04-01');

INSERT INTO orders VALUES
(101,1,'2022-02-01',120),
(102,2,'2022-02-05',80),
(103,1,'2022-03-01',150),
(104,3,'2022-03-15',200),
(105,2,'2022-04-01',50),
(106,3,'2022-04-10',300);

INSERT INTO products VALUES
(1,'Laptop','Electronics',800),
(2,'Phone','Electronics',500),
(3,'Tablet','Electronics',300),
(4,'Desk','Furniture',200),
(5,'Chair','Furniture',100);

INSERT INTO order_items VALUES
(101,1,1),
(101,2,1),
(102,2,1),
(103,1,1),
(104,3,2),
(105,4,1),
(106,1,2);


/* =========================================================
   BASIC & INTERMEDIATE SQL QUESTIONS (1–12)
   ========================================================= */

-- Q1. Count total customers
-- Layman Explanation:
-- This question simply asks: "How many customers do we have?"
-- COUNT(*) counts every row in the customers table.
-- Each row represents one customer.
Select Count(*) As total_customers
From customers;


-- Q2. Find customers from New York
-- Layman Explanation:
-- We only want customers who live in New York.
-- WHERE is used to filter rows based on a condition.
Select * From customers
Where city = 'New York';

select * from orders;
-- Q3. Total orders per customer
-- Layman Explanation:
-- Each order belongs to one customer.
-- We group orders by customer_id
-- and count how many orders each customer placed.
Select c.customer_name, o.customer_id, count(*) As Total_orders 
From orders o 
Join customers c On c.customer_id = o.customer_id
Group By o.customer_id, c.customer_name

-- Q4. Total revenue
-- Layman Explanation:
-- Revenue means total money earned.
-- SUM(amount) adds all order values together.
Select Sum(amount) As Total_Revenue
From orders;


-- Q5. Average order value
-- Layman Explanation:
-- This tells us the average amount per order.
-- AVG automatically divides total sum by number of orders.
Select Round(Avg(amount),2) As Average_order_value
From orders;


-- Q6. Customers who signed up in 2022
-- Layman Explanation:
-- We check the signup_date column
-- and keep only customers whose signup date falls in 2022.
Select * From customers
Where signup_date between '2022-01-01' and '2022-12-31';


-- Q7. Customers with more than one order
-- Layman Explanation:
-- First, orders are grouped by customer.
-- COUNT(*) gives total orders per customer.
-- HAVING filters groups, not individual rows.
Select customer_id, count(*) As Total_orders
From orders
Group By customer_id
Having count(*) > 1;

select * from orders;
-- Q8. Customer name with total spending
-- Layman Explanation:
-- Orders only have customer_id, not name.
-- So we join customers and orders.
-- Then we add up the order amounts for each customer.
Select 
	c.customer_name,
	sum(o.amount) As Total_spending
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_id
Having sum(o.amount) >= 500;


-- Q9. Customers with no orders
-- Layman Explanation:
-- LEFT JOIN keeps all customers.
-- If a customer has no order, order_id becomes NULL.
-- We filter those NULL values.
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q10. Orders placed in March 2022
-- Layman Explanation:
-- We filter orders where the order date falls in March 2022.
Select * From orders 
Where order_date between '2022-03-01' And '2022-03-31';


-- Q11. Highest order amount
-- Layman Explanation:
-- MAX returns the largest value from a column.
-- This finds the biggest order amount.
Select Max(amount) As Highest_order_amount
From orders;

-- Q12. Total quantity sold per product
-- Layman Explanation:
-- order_items tells how many units were sold.
-- We group by product and sum the quantities.
Select 
	p.product_name,
	sum(t.quantity) As Total_quantity
From products p
Join order_items t On p.product_id = t.product_id
Group By p.product_name;
/* =========================================================
   ADVANCED SQL QUESTIONS (13–20)
   ========================================================= */

-- Q13. Rank customers by total spending
-- Layman Explanation:
-- First, total spending is calculated per customer.
-- Then RANK() assigns positions based on spending.
-- Highest spender gets rank 1.
Select 
	c.customer_name,
	Sum(o.amount) As total_spent,
	Rank() Over(Order By Sum(o.amount) Desc) As spending_rnk
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_id;

-- Q14. Top 2 highest-spending customers
-- Layman Explanation:
-- We reuse the ranking logic in a subquery.
-- Then we filter only rank 1 and 2.
Select * From (
Select 
	c.customer_name,
	Sum(o.amount) As total_spent,
	Rank() Over(Order By Sum(o.amount) Desc) As spending_rnk
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_id) 
as ranked
Where spending_rnk <= 2;



-- Q15. Running total of revenue by date
-- Layman Explanation:
-- First we calculate daily revenue.
-- Then window SUM adds revenue day by day cumulatively.
-- This helps track growth over time.
Select 
	order_date,
	sum(amount) as daily_revenue,
	sum(sum(amount)) Over (Order By order_date) As running_total
From orders
Group By order_date;


-- Q16. Category-wise revenue
-- Layman Explanation:
-- Revenue depends on quantity × price.
-- We join order_items and products.
-- Then group by product category.
Select 
	p.category,
	Sum(p.price * t.quantity) As Revenue
From products p
Join order_items t On p.product_id = t.product_id
Group By p.category;

-- Q17. Most sold product (by quantity)
-- Layman Explanation:
-- We sum quantities sold per product.
-- Then sort descending.
-- LIMIT 1 returns the top product.
Select 
	p.product_name,
	sum(t.quantity) As total_sold
From order_items t
Join products p On t.product_id = p.product_id
Group By p.product_id
Order By total_sold desc
Limit 1;


-- Q18. Customers spending above average
-- Layman Explanation:
-- First calculate total spending per customer.
-- Then compare it with average order amount.
-- Customers spending more than average are returned.
Select * From 
(
Select 
	c.customer_name,
	sum(o.amount) As total_spent
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_id
) t Where total_spent > (Select Avg(amount) from orders);


-- Q19. Customer spending classification
-- Layman Explanation:
-- CASE works like if–else.
-- We categorize customers into High, Medium, Low spenders.
Select 
	c.customer_name,
	Sum(o.amount) As total_spent,
	Case
		When sum(o.amount) >= 500 Then 'High'
		When sum(o.amount) >= 150 Then 'Medium'
		Else 'Low'
	End As spender_category
From customers c
Join orders o On c.customer_id = o.customer_id
Group By c.customer_id
Order By total_spent Desc;
	


-- Q20. Customers who purchased Electronics
-- Layman Explanation:
-- We connect customers → orders → order_items → products.
-- DISTINCT avoids duplicate customer names.
-- Filter category as Electronics.
Select 
	Distinct c.customer_name
From customers c
Join orders o On c.customer_id = o.customer_id
Join order_items t On o.order_id = t.order_id
JOin products p On p.product_id = t.product_id
Where p.category = 'Furniture';



