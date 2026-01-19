CREATE SCHEMA IF NOT EXISTS de_portfolio;

CREATE TABLE IF NOT EXISTS de_portfolio.customers (
  customer_id   INT PRIMARY KEY,
  full_name     TEXT NOT NULL,
  email         TEXT UNIQUE,
  city          TEXT,
  state         TEXT,
  created_at    TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS de_portfolio.products (
  product_id    INT PRIMARY KEY,
  product_name  TEXT NOT NULL,
  category      TEXT NOT NULL,
  unit_price    NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE IF NOT EXISTS de_portfolio.orders (
  order_id      INT PRIMARY KEY,
  customer_id   INT NOT NULL REFERENCES de_portfolio.customers(customer_id),
  order_date    DATE NOT NULL,
  status        TEXT NOT NULL CHECK (status IN ('PAID','CANCELED','PENDING'))
);

CREATE TABLE IF NOT EXISTS de_portfolio.order_items (
  order_id      INT NOT NULL REFERENCES de_portfolio.orders(order_id),
  product_id    INT NOT NULL REFERENCES de_portfolio.products(product_id),
  quantity      INT NOT NULL CHECK (quantity > 0),
  unit_price    NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY (order_id, product_id)
);
