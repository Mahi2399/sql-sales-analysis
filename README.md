<p align="center">
  <img src="images/banner.svg" alt="banner" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-0b1030?style=for-the-badge&logo=mysql&logoColor=00f0ff" />
  <img src="https://img.shields.io/badge/Joins_%26_Subqueries-0b1030?style=for-the-badge&logo=mysql&logoColor=7b61ff" />
  <img src="https://img.shields.io/badge/Analytics-0b1030?style=for-the-badge&logo=databricks&logoColor=ff2bd6" />
</p>

# SQL for Data Analysis: MySQL

Two MySQL projects. The first filters and sorts a real-world film-rental database. The second designs a relational sales database from scratch and answers business questions with **joins, aggregation, `HAVING` and subqueries**.

> Module 8 and Module 9 assignments for the **AI Native Data Analytics** course at [OSTAD](https://ostad.app/en) (Batch 21).

| Project | Database | Concepts |
|---------|----------|----------|
| [Module 8: Maven Movies exploration](module-8-maven-movies/module-8-sql-assignment.sql) | `mavenmovies` (a 19-table DVD-rental database) | `SHOW TABLES`, `SELECT`, `WHERE`, `BETWEEN`, `AND`, `ORDER BY` |
| [Module 9: Sales database analysis](module-9-sales-database/module-9-advanced-sql-assignment.sql) | `Module09_SQL` (designed and built by me) | `CREATE TABLE`, primary and foreign keys, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, nested subqueries |

> 📌 See also my larger university project: **[RFL Group Database](https://github.com/Mahi2399/rfl-group-database-sql)**, a 20-table manufacturing database with 10 business-analysis queries.

---

## Module 9: Sales database analysis

### Schema

```sql
CREATE TABLE Customers (
    Customer_ID   INT          NOT NULL PRIMARY KEY,
    Customer_Name VARCHAR(250) NOT NULL,
    City          VARCHAR(50)  NOT NULL
);

CREATE TABLE Orders (
    Order_ID    INT            NOT NULL PRIMARY KEY,
    Customer_ID INT            NOT NULL,
    Product     VARCHAR(50)    NOT NULL,
    Quantity    INT            NOT NULL,
    Price       DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (Customer_ID) REFERENCES Customers (Customer_ID)
);
```

The database has 12 customers across 10 Bangladeshi cities and 20 orders for 8 electronics products. Two customers have no orders on purpose, so the `LEFT JOIN` query has something to show.

### Business questions and queries

| # | Question | Technique |
|---|----------|-----------|
| 1 | Which customers bought what? | `INNER JOIN` |
| 2 | Show every customer, including those who have never ordered | `LEFT JOIN`, where the missing orders appear as `NULL` |
| 3 | What is total revenue per product, highest first? | `SUM(Quantity * Price)`, `GROUP BY`, `ORDER BY DESC` |
| 4 | How many units of each product were sold? | `SUM(Quantity)`, `GROUP BY` |
| 5 | Which products earn more than 100,000? | `GROUP BY` + `HAVING` |
| 6 | Who are the top customers by spend? | `JOIN` + `GROUP BY` + `ORDER BY` |
| 7 | Which customers spend more than the average customer? | Subquery inside `HAVING` |
| 8 | What is the revenue for each customer and product combination? | `JOIN` + `SUM` + multi-column `GROUP BY` |

**Example: customers who spend more than the average customer (question 7)**

```sql
SELECT c.Customer_Name,
       SUM(o.Quantity * o.Price) AS Total_Sales
FROM Customers AS c
INNER JOIN Orders AS o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING SUM(o.Quantity * o.Price) > (
    SELECT AVG(Customer_Total)
    FROM (SELECT SUM(Quantity * Price) AS Customer_Total
          FROM Orders
          GROUP BY Customer_ID) AS Customer_Total
)
ORDER BY Total_Sales DESC;
```

The inner query totals each customer's spend, the middle query averages those totals (BDT 97,705), and the outer query keeps only the customers above that average.

| Customer_Name | Total_Sales |
|---------------|------------:|
| Jamil Iqbal   | 215,000.00 |
| Rahim Islam   | 172,550.00 |
| Tanvir Islam  | 137,000.00 |
| Fahim Kabir   | 133,000.00 |
| Labib Siddiq  | 113,000.00 |

![Product sales](images/product-sales.png)

**Findings:** Laptops (370,000) and smartphones (350,000) together account for 74% of revenue. Only three products (Laptop, Smartphone and Monitor) pass the 100,000 threshold. The top 5 of the 10 active customers generate 79% of all sales.

---

## Module 8: Maven Movies exploration

These queries run against the `film` table of the Maven Movies database:

- List every table in the database, then preview each one
- Choose specific columns (`title`, `rating`, `rental_rate`)
- Filter by an exact value (`rating = 'PG-13'`), a threshold (`length > 150`) and a range (`replacement_cost BETWEEN 15 AND 20`)
- Combine conditions: R-rated films with a rental rate of 4.99
- Sort numerically (longest films first) and alphabetically (titles A to Z)
- Write one final query that combines `SELECT`, `WHERE … AND …` and `ORDER BY … DESC`

## How to run

```bash
# Module 9 is self-contained: it creates the database, the tables and the data
mysql -u root -p < module-9-sales-database/module-9-advanced-sql-assignment.sql

# Module 8 needs the Maven Movies sample database loaded first
mysql -u root -p < module-8-maven-movies/module-8-sql-assignment.sql
```

Or open either file in **MySQL Workbench** and run it with ⚡ (*Execute*).

All queries were tested on MySQL-compatible MariaDB 10.11.

## Tools

MySQL · MySQL Workbench · Relational database design

---
**Author:** Md. Ridwanul Kabir Mahi, BBA (MIS), BRAC University
