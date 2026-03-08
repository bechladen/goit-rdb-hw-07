USE mydb;

-- 1. Витягнути рік/місяць/день з date (5 атрибутів)
SELECT
  id,
  date,
  YEAR(STR_TO_DATE(date, '%Y-%m-%d'))  AS year,
  MONTH(STR_TO_DATE(date, '%Y-%m-%d')) AS month,
  DAY(STR_TO_DATE(date, '%Y-%m-%d'))   AS day
FROM orders;

-- 2. Додати 1 день до date
SELECT
  id,
  date,
  DATE_ADD(STR_TO_DATE(date, '%Y-%m-%d'), INTERVAL 1 DAY) AS date_plus_1_day
FROM orders;

-- 3. Показати timestamp (секунди від 1970-01-01)
SELECT
  id,
  date,
  UNIX_TIMESTAMP(STR_TO_DATE(date, '%Y-%m-%d')) AS date_unix_seconds
FROM orders;

-- 4. COUNT рядків у межах дат
SELECT COUNT(*) AS orders_in_range
FROM orders
WHERE STR_TO_DATE(date, '%Y-%m-%d')
BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5. JSON-об’єкт {"id": ..., "date": ...}
SELECT
  id,
  date,
  JSON_OBJECT('id', id, 'date', date) AS json_obj
FROM orders;