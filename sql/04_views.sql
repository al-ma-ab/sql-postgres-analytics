CREATE OR REPLACE VIEW de_portfolio.vw_order_totals AS
SELECT
  o.order_id,
  o.order_date,
  o.status,
  o.customer_id,
  SUM(oi.quantity * oi.unit_price) AS order_total
FROM de_portfolio.orders o
JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.order_date, o.status, o.customer_id;
