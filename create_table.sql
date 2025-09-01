-- write your table creation sql here!
DROP TABLE IF EXISTS daily_stock_data;

CREATE TABLE daily_stock_data (
    record_date DATE PRIMARY KEY,
    open_price NUMERIC(8, 4) NOT NULL,
    high NUMERIC(8, 4) NOT NULL,
    low NUMERIC(8, 4) NOT NULL,
    close_price NUMERIC(8, 4) NOT NULL,
    adj_close NUMERIC(8, 4) NOT NULL,
    volume NUMERIC(9, 0) NOT NULL
);