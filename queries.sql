-- write your queries underneath each number:
 
-- 1. the total number of rows in the database
SELECT COUNT(*) FROM daily_stock_data;

-- 2. show the first 15 rows, but only display 3 columns
SELECT high, low, volume FROM daily_stock_data LIMIT 15;

-- 3. do the same as above, but chose a column to sort on, and sort in descending order
SELECT high, low, volume FROM daily_stock_data ORDER BY volume DESC LIMIT 15;

-- 4. add a new column without a default value
ALTER TABLE daily_stock_data ADD COLUMN hi_lo_diff NUMERIC(8, 4);

-- 5. set the value of that new column
UPDATE daily_stock_data SET hi_lo_diff = high - low;

-- 6. show only the unique (non duplicates) of a column
SELECT DISTINCT hi_lo_diff FROM daily_stock_data LIMIT 25;

-- 7.group rows together by a column value (your choice) and use an aggregate function to calculate something about that group 
SELECT DATE_TRUNC('year', record_date) AS year_start, AVG(close_price) AS avg_close FROM daily_stock_data 
GROUP BY year_start 
ORDER BY year_start;

-- 8. now, using the same grouping query or creating another one, find a way to filter the query results based on the values for the groups 
SELECT DATE_TRUNC('year', record_date) AS year_start, AVG(close_price) AS avg_close FROM daily_stock_data 
GROUP BY year_start HAVING AVG(close_price) > 200 
ORDER BY year_start;

-- 9. writing a query that looks at the value in hi_lo_diff column for the most recent 20 entries
SELECT record_date, hi_lo_diff FROM daily_stock_data ORDER BY record_date DESC LIMIT 20;

-- 10. writing a query that counts how many days there have been where volume is greater than 50 million
SELECT COUNT(*) FROM daily_stock_data WHERE volume > 50000000;

-- 11. showing only records where the difference between the daily low and daily high is greater than 25%
SELECT record_date, high, low, hi_lo_diff FROM daily_stock_data WHERE hi_lo_diff/low > 0.25;

-- 12. showing the percent change betewen close price and open price for first 15 entries
 SELECT (close_price-open_price)/open_price AS percent_change FROM daily_stock_data LIMIT 15;

