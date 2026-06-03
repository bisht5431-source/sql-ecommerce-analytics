<h1 align="center">🛒 E-Commerce SQL Analytics</h1>

<p align="center">
  <b>A complete SQL practice project simulating a real-world e-commerce database</b><br/>
  <i>Covers customer behaviour, revenue analysis, product performance & advanced window functions</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-MySQL%20%7C%20PostgreSQL-blue?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Level-Beginner%20to%20Advanced-green?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Queries-20%2B-orange?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge"/>
</p>

---

## 📌 Project Overview

This project demonstrates **real-world SQL skills** used by Data Analysts — from basic aggregations to advanced window functions. It is built on a mini e-commerce schema with customers, orders, products, and order items.

Every query includes a **plain-English explanation**, making it perfect for:
- 🎯 Interview preparation
- 📚 SQL learning & revision
- 💼 Portfolio demonstration

---

## 🗂️ Database Schema

```
customers ──┐
            ├──► orders ──► order_items ──► products
            │
            └── (customer_id is the key link)
```

### Tables

| Table | Description | Key Columns |
|---|---|---|
| `customers` | User profiles | customer_id, customer_name, city, signup_date |
| `orders` | Purchase records | order_id, customer_id, order_date, amount |
| `products` | Product catalogue | product_id, product_name, category, price |
| `order_items` | Order line items | order_id, product_id, quantity |

---

## 📊 Sample Data Snapshot

**Customers**
| customer_id | customer_name | city | signup_date |
|---|---|---|---|
| 1 | Alice | New York | 2022-01-10 |
| 2 | Bob | Los Angeles | 2022-02-15 |
| 3 | Charlie | New York | 2022-03-12 |
| 4 | David | Chicago | 2022-01-20 |
| 5 | Eva | Los Angeles | 2022-04-01 |

**Orders**
| order_id | customer_id | order_date | amount |
|---|---|---|---|
| 101 | 1 (Alice) | 2022-02-01 | ₹120 |
| 104 | 3 (Charlie) | 2022-03-15 | ₹200 |
| 106 | 3 (Charlie) | 2022-04-10 | ₹300 |

---

## 🧩 Query Categories

### 🟢 Basic Queries (Q1–Q12)

| # | Question | Concept Used |
|---|---|---|
| Q1 | Count total customers | `COUNT(*)` |
| Q2 | Find customers from New York | `WHERE` filter |
| Q3 | Total orders per customer | `JOIN` + `GROUP BY` |
| Q4 | Total revenue | `SUM()` |
| Q5 | Average order value | `AVG()` + `ROUND()` |
| Q6 | Customers who signed up in 2022 | `BETWEEN` on dates |
| Q7 | Customers with more than one order | `HAVING COUNT(*) > 1` |
| Q8 | Customer name with total spending ≥ 500 | `JOIN` + `SUM` + `HAVING` |
| Q9 | Customers with no orders | `LEFT JOIN` + `IS NULL` |
| Q10 | Orders placed in March 2022 | Date range filter |
| Q11 | Highest order amount | `MAX()` |
| Q12 | Total quantity sold per product | Multi-table `JOIN` + `SUM` |

---

### 🔴 Advanced Queries (Q13–Q20)

| # | Question | Concept Used |
|---|---|---|
| Q13 | Rank customers by total spending | `RANK()` window function |
| Q14 | Top 2 highest-spending customers | Subquery + `RANK()` |
| Q15 | Running total of revenue by date | `SUM() OVER (ORDER BY)` |
| Q16 | Category-wise revenue | Multi-table join + `GROUP BY` |
| Q17 | Most sold product by quantity | `ORDER BY` + `LIMIT 1` |
| Q18 | Customers spending above average | Subquery with `AVG()` |
| Q19 | Customer spending classification | `CASE WHEN` logic |
| Q20 | Customers who purchased Electronics | 4-table `JOIN` + `DISTINCT` |

---

## 💡 Key SQL Concepts Covered

```
✅ SELECT, WHERE, GROUP BY, HAVING, ORDER BY
✅ JOINs — INNER, LEFT JOIN
✅ Aggregate Functions — SUM, COUNT, AVG, MAX, MIN
✅ Window Functions — RANK(), SUM() OVER()
✅ Subqueries (inline views)
✅ CASE WHEN conditional logic
✅ Date filtering with BETWEEN
✅ DISTINCT for deduplication
✅ ROUND() for formatted output
✅ NULL handling with IS NULL
```

---

## 🔍 Query Highlight — Running Revenue Total

```sql
-- Cumulative revenue growth over time
SELECT 
    order_date,
    SUM(amount) AS daily_revenue,
    SUM(SUM(amount)) OVER (ORDER BY order_date) AS running_total
FROM orders
GROUP BY order_date;
```

**Output:**
| order_date | daily_revenue | running_total |
|---|---|---|
| 2022-02-01 | 120 | 120 |
| 2022-02-05 | 80 | 200 |
| 2022-03-01 | 150 | 350 |
| 2022-03-15 | 200 | 550 |
| 2022-04-01 | 50 | 600 |
| 2022-04-10 | 300 | 900 |

---

## 🔍 Query Highlight — Customer Spending Classification

```sql
SELECT 
    c.customer_name,
    SUM(o.amount) AS total_spent,
    CASE
        WHEN SUM(o.amount) >= 500 THEN 'High'
        WHEN SUM(o.amount) >= 150 THEN 'Medium'
        ELSE 'Low'
    END AS spender_category
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC;
```

---

## 🚀 How to Run This Project

### Option 1 — MySQL / PostgreSQL (Local)
```bash
# Step 1: Open your SQL client (MySQL Workbench, pgAdmin, DBeaver)
# Step 2: Run the full SQL file top to bottom
# Step 3: The tables will be created and populated automatically
# Step 4: Run individual queries to explore the results
```

### Option 2 — Online (No Installation)
> Use any of these free SQL sandboxes:
- 🔗 [db-fiddle.com](https://www.db-fiddle.com)
- 🔗 [sqlfiddle.com](http://sqlfiddle.com)
- 🔗 [sqliteonline.com](https://sqliteonline.com)

Paste the full file → Run → Done ✅

---

## 📁 File Structure

```
📦 sql-ecommerce-analytics/
 ┣ 📄 README.md                  ← You are here
 ┗ 📄 ecommerce_queries.sql      ← All queries with explanations
```

---

## 🧠 What I Learned

- How to design a **normalised relational schema** for an e-commerce system
- Writing **multi-table JOINs** across 3–4 tables simultaneously
- Using **window functions** (`RANK`, running totals) for analytical insights
- Building **subqueries** to filter against aggregated results
- Applying **CASE WHEN** for business-friendly customer segmentation
- Handling **NULL values** to identify missing or incomplete data

---

## 👤 Author

**Manish Bisht** — Data Analyst

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/dataanalyst-manish)
[![GitHub](https://img.shields.io/badge/GitHub-Portfolio-black?style=flat-square&logo=github)](https://github.com/bisht5431-source)

---

## 📂 More Projects

> 🔗 Check out my full portfolio: [github.com/bisht5431-source](https://github.com/bisht5431-source)

| Project | Tools | Description |
|---|---|---|
| Prima Crust Pizza Sales Dashboard | Power BI · DAX · SQL | Revenue KPIs on 48K+ transactions |
| Credit Card Analysis Dashboard | Power BI · DAX · SQL | Portfolio & transaction behaviour analysis |
| E-Commerce SQL Analytics | SQL · MySQL | This project |

---

<p align="center">
  ⭐ <b>If you found this helpful, please star the repository!</b> ⭐<br/>
  <i>It motivates me to keep building more projects like this.</i>
</p># sql-ecommerce-analytics
