-- 1) Receita total (somente pedidos PAID)
SELECT
  SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM de_portfolio.orders o
JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'PAID';

-- 2) Receita por dia
SELECT
  o.order_date,
  SUM(oi.quantity * oi.unit_price) AS revenue
FROM de_portfolio.orders o
JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'PAID'
GROUP BY o.order_date
ORDER BY o.order_date;

-- 3) Top 3 produtos por receita
SELECT
  p.product_name,
  SUM(oi.quantity * oi.unit_price) AS revenue
FROM de_portfolio.orders o
JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
JOIN de_portfolio.products p ON p.product_id = oi.product_id
WHERE o.status = 'PAID'
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 3;

-- 4) Receita por cliente (com ranking)
SELECT
  c.full_name,
  SUM(oi.quantity * oi.unit_price) AS revenue,
  DENSE_RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS revenue_rank
FROM de_portfolio.orders o
JOIN de_portfolio.customers c ON c.customer_id = o.customer_id
JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'PAID'
GROUP BY c.full_name
ORDER BY revenue DESC;

-- 5) Ticket médio por cliente (apenas pedidos PAID)
WITH paid_orders AS (
  SELECT
    o.order_id,
    o.customer_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
  FROM de_portfolio.orders o
  JOIN de_portfolio.order_items oi ON oi.order_id = o.order_id
  WHERE o.status = 'PAID'
  GROUP BY o.order_id, o.customer_id
)
SELECT
  c.full_name,
  ROUND(AVG(po.order_total), 2) AS avg_ticket
FROM paid_orders po
JOIN de_portfolio.customers c ON c.customer_id = po.customer_id
GROUP BY c.full_name
ORDER BY avg_ticket DESC;