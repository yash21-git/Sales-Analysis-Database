
-- 🍫 Chocolate Company SQL Project

-- -----------------------------
-- 📦 PART 1: Data Exploration, Filtering, Joins, Case Statements
-- -----------------------------

-- View raw tables
SELECT * FROM sales;
SELECT * FROM geo;
SELECT * FROM product;
SELECT * FROM people;

-- Basic selections
SELECT SaleDate, Amount, Customers FROM sales;
SELECT Amount, Customers, GeoID FROM sales;
SELECT SaleDate, Amount, Boxes, Amount/Boxes FROM sales;
SELECT SaleDate, Amount, Boxes, Amount/Boxes AS 'Amount per box' FROM sales;

-- Filtering and sorting
SELECT * FROM sales WHERE amount > 10000 ORDER BY amount DESC;
SELECT * FROM sales WHERE geoid = 'g1' ORDER BY PID, amount DESC;
SELECT * FROM sales WHERE amount > 10000 AND SaleDate >= '2022-01-01';
SELECT SaleDate, amount FROM sales WHERE amount > 10000 AND YEAR(SaleDate) = 2022 ORDER BY amount DESC;

-- Range filtering
SELECT * FROM sales WHERE boxes > 0 AND boxes <= 50;
SELECT * FROM sales WHERE boxes BETWEEN 0 AND 50;

-- Weekday filter
SELECT Saledate, Amount, Boxes, WEEKDAY(SaleDate) FROM sales WHERE WEEKDAY(SaleDate) = 4;

-- IN and LIKE examples
SELECT * FROM people WHERE team = 'Delish' OR team = 'Jucies';
SELECT * FROM people WHERE team IN ('Delish', 'Jucies');
SELECT * FROM people WHERE salesperson LIKE 'B%';
SELECT * FROM people WHERE salesperson LIKE '%B%';

-- CASE statements
SELECT SaleDate, Amount,
  CASE
    WHEN Amount < 1000 THEN 'under 1k'
    WHEN Amount < 5000 THEN 'under 5k'
    WHEN Amount < 10000 THEN 'under 10k'
    ELSE '10k or more'
  END AS 'Amount Category'
FROM sales;

-- Joins
SELECT s.SaleDate, s.Amount, p.salesperson, s.SPID, p.SPID FROM sales s JOIN people p ON p.SPID = s.SPID;
SELECT s.SaleDate, s.Amount, pr.Product FROM sales s LEFT JOIN products pr ON pr.PID = s.PID;
SELECT s.SaleDate, s.Amount, p.SalesPerson, pr.product, p.team
FROM sales s
JOIN people p ON p.SPID = s.SPID
JOIN products pr ON pr.PID = s.PID;

-- Join with filters
SELECT s.SaleDate, s.Amount, p.SalesPerson, pr.product, p.team
FROM sales s
JOIN people p ON p.SPID = s.SPID
JOIN products pr ON pr.PID = s.PID
WHERE s.amount < 500 AND p.Team = 'Delish';

SELECT s.SaleDate, s.Amount, p.SalesPerson, pr.product, p.team
FROM sales s
JOIN people p ON p.SPID = s.SPID
JOIN products pr ON pr.PID = s.PID
JOIN geo g ON g.GeoID = s.GeoID
WHERE s.amount < 500 AND p.team = 'Jucies' AND g.Geo IN ('New Zealand', 'India')
ORDER BY SaleDate;

-- Group by summaries
SELECT g.Geo, SUM(amount), AVG(amount), SUM(boxes)
FROM sales s
JOIN geo g ON s.GeoID = g.GeoID
GROUP BY g.Geo;

SELECT pr.category, p.team, SUM(boxes), SUM(amount)
FROM sales s
JOIN people p ON p.spid = s.spid
JOIN products pr ON pr.pid = s.pid
WHERE p.team <> ''
GROUP BY pr.category, p.team
ORDER BY pr.category, p.team;

SELECT pr.Product, SUM(s.amount) AS 'Total Amount'
FROM sales s
JOIN products pr ON pr.pid = s.pid
GROUP BY pr.Product
ORDER BY 'Total Amount' DESC LIMIT 10;

-- -----------------------------
-- 📦 PART 2: Aggregations, More Joins, Derived Tables
-- -----------------------------

-- Counts and averages
SELECT COUNT(*) FROM sales;
SELECT COUNT(Amount) FROM sales;
SELECT COUNT(*) FROM people;
SELECT COUNT(*) FROM geo;

SELECT AVG(Amount) FROM sales;
SELECT AVG(Customers) FROM sales;
SELECT AVG(Boxes) FROM sales;
SELECT AVG(Cost_per_box) FROM products;

-- Max and min values
SELECT MAX(Amount) FROM sales;
SELECT MAX(Customers) FROM sales;
SELECT MAX(Boxes) FROM sales;
SELECT MAX(Cost_per_box) FROM products;

SELECT MIN(Amount) FROM sales;
SELECT MIN(Customers) FROM sales;
SELECT MIN(Boxes) FROM sales;

-- Standard deviation
SELECT STDDEV(Amount) FROM sales;
SELECT STDDEV(Customers) FROM sales;

-- Null checks
SELECT * FROM people WHERE Team = ' ';
SELECT * FROM people WHERE Team IS NULL;
SELECT * FROM people WHERE Team IS NOT NULL AND Team != '';

-- Describe tables
DESCRIBE people;
DESCRIBE sales;
DESCRIBE geo;
DESCRIBE products;

-- More joins
SELECT sales.Amount, geo.Geo, geo.Region FROM sales INNER JOIN geo ON sales.GeoID = geo.GeoID;
SELECT sales.Amount, sales.Boxes, people.Location, people.Team FROM sales INNER JOIN people ON sales.SPID = people.SPID;

SELECT sales.Amount, sales.Boxes, sales.Customers, sales.SaleDate, people.Location, people.Salesperson, people.Team,
       geo.Geo, geo.Region, products.Category, products.Cost_per_box
FROM sales
JOIN people ON sales.SPID = people.SPID
JOIN geo ON sales.GeoID = geo.GeoID
JOIN products ON sales.PID = products.PID;

-- Group by with aggregations
SELECT GeoID, AVG(Amount) AS avg_amount FROM sales GROUP BY GeoID;
SELECT GeoID, AVG(Boxes) AS avg_boxes FROM sales GROUP BY GeoID;
SELECT GeoID, MAX(Amount) AS max_amount FROM sales GROUP BY GeoID;
SELECT GeoID, MAX(Boxes) AS max_boxes FROM sales GROUP BY GeoID;
SELECT GeoID, MAX(Customers) AS max_customers FROM sales GROUP BY GeoID;
SELECT GeoID, AVG(Customers) AS avg_customers FROM sales GROUP BY GeoID;

-- Filtering + joins
SELECT sales.* FROM sales JOIN geo ON geo.GeoID = sales.GeoID WHERE geo.Geo = 'Canada';
SELECT * FROM sales WHERE GeoID = 'G3' AND Amount > 5000;

-- More LIKE filters
SELECT * FROM people WHERE Salesperson LIKE 'b%';
SELECT * FROM people WHERE Salesperson LIKE 'a%';
SELECT * FROM people WHERE Salesperson LIKE '%n';
SELECT * FROM people WHERE Salesperson LIKE '%or%';
SELECT * FROM people WHERE Salesperson LIKE '_r%';
SELECT * FROM people WHERE Salesperson LIKE 'a___%';
SELECT * FROM people WHERE Salesperson LIKE 'a%n';
SELECT * FROM people WHERE Salesperson NOT LIKE 'a';

-- IN clause
SELECT * FROM Sales WHERE GeoID IN ('G3', 'G2');

-- Table creation via joins
CREATE TABLE sales_geo AS
SELECT sales.Amount, sales.Boxes, sales.SaleDate, sales.Customers
FROM sales JOIN geo ON sales.GeoID = geo.GeoID;

CREATE TABLE sales_people AS
SELECT sales.Amount, sales.Boxes, sales.SaleDate, sales.Customers
FROM sales JOIN people ON sales.SPID = people.SPID;

CREATE TABLE sales_products AS
SELECT sales.Amount, sales.Boxes, sales.SaleDate, sales.Customers
FROM sales JOIN products ON sales.PID = products.PID;

-- Table review and cleanup
SHOW TABLES;
SELECT * FROM sales_people;

CREATE TABLE sales_products1 AS
SELECT sales.Amount, sales.Boxes, sales.SaleDate, sales.Customers
FROM sales INNER JOIN products ON sales.PID = products.PID;
SELECT * FROM sales_products1;
DROP TABLE sales_products1;

-- Join chaining
SELECT sales.Amount, sales.Boxes, sales.GeoID, sales.SPID, geo.Geo, geo.Region, people.Team, people.Location
FROM ((sales INNER JOIN geo ON sales.GeoID = geo.GeoID)
      INNER JOIN people ON sales.SPID = people.SPID);

CREATE TABLE sales_geo_peo AS
SELECT sales.Amount, sales.Boxes, sales.GeoID, sales.SPID, geo.Geo, geo.Region, people.Team, people.Location
FROM ((sales INNER JOIN geo ON sales.GeoID = geo.GeoID)
      INNER JOIN people ON sales.SPID = people.SPID);

SELECT * FROM sales_geo_peo;
DROP TABLE sales_geo;
DROP TABLE sales_people;
DROP TABLE sales_products;

-- Left join and cross joins
SELECT sales.Amount, sales.Boxes, geo.Geo FROM sales LEFT JOIN geo ON sales.GeoID = geo.GeoID ORDER BY Geo;
SELECT * FROM sales CROSS JOIN geo;
SELECT * FROM sales CROSS JOIN people;
SELECT * FROM sales CROSS JOIN products;
