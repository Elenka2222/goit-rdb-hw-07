USE mydb; 
-- 1
SELECT id, date, YEAR(date) as year, MONTH(date) as month, DAY(date) as day FROM orders;

-- 2
SELECT id, date, DATE_ADD(date, INTERVAL 1 DAY) as new_date FROM orders;

-- 3
SELECT id, date, unix_timestamp(date) FROM orders;

-- 4
SELECT count(*) as orders_count
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' and '1996-10-08 00:00:00';

-- 5
SELECT id, date, JSON_OBJECT('id', id, 'date', date) as json_data FROM orders;
