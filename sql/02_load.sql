\copy de_portfolio.customers(customer_id,full_name,email,city,state)
FROM '/home/cerebro/PycharmProjects/sql-postgres-analytics/data/customers.csv' DELIMITER ',' CSV HEADER;

\copy de_portfolio.products(product_id,product_name,category,unit_price)
FROM '/home/cerebro/PycharmProjects/sql-postgres-analytics/data/data/products.csv' DELIMITER ',' CSV HEADER;

\copy de_portfolio.orders(order_id,customer_id,order_date,status)
FROM '/home/cerebro/PycharmProjects/sql-postgres-analytics/data/orders.csv' DELIMITER ',' CSV HEADER;

\copy de_portfolio.order_items(order_id,product_id,quantity,unit_price)
FROM '/home/cerebro/PycharmProjects/sql-postgres-analytics/data/order_items.csv' DELIMITER ',' CSV HEADER;