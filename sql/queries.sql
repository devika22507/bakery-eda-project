-- Top 10 selling items
SELECT Items, COUNT(*) AS total_sales
FROM bakery
GROUP BY Items
ORDER BY total_sales DESC
LIMIT 10;

-- Sales by Daypart
SELECT Daypart, COUNT(*) AS total
FROM bakery
GROUP BY Daypart;

-- Weekday vs Weekend
SELECT DayType, COUNT(*) AS total
FROM bakery
GROUP BY DayType;

-- Morning popular items
SELECT Items, COUNT(*) 
FROM bakery
WHERE Daypart = 'Morning'
GROUP BY Items
ORDER BY COUNT(*) DESC;

-- Total transactions
SELECT COUNT(DISTINCT TransactionNo) FROM bakery;