.headers on
.mode box
.nullvalue NULL

SELECT
  o.order_id,
  o.order_date,
  o.status AS order_status,
  o.payment_method,
  o.total AS order_total,
  u.user_id,
  u.name AS user_name,
  u.country AS user_country,
  u.segment AS user_segment,
  oi.order_item_id,
  p.product_id,
  p.name AS product_name,
  p.category,
  p.subcategory,
  oi.quantity,
  oi.unit_price,
  oi.discount,
  ROUND(oi.quantity * oi.unit_price * (1 - oi.discount), 2) AS line_total,
  r.review_id,
  r.rating,
  r.review_date,
  r.title AS review_title
FROM orders o
JOIN users u ON u.user_id = o.user_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
LEFT JOIN reviews r
  ON r.user_id = u.user_id
 AND r.product_id = p.product_id
ORDER BY o.order_id, oi.order_item_id, r.review_id;

