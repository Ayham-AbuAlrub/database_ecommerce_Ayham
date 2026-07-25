-- ============================================================================
-- BATMAN TECHNOLOGY - Constraint Validation Tests
-- File: 03_validation_tests.sql
-- Description: 10 Intentional failure queries testing schema constraint enforcement.
-- Target DB: PostgreSQL (Neon Compatible)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- TEST 1: Insert user with duplicate email
-- Constraint: UNIQUE (users.email) -> users_email_key
-- ----------------------------------------------------------------------------
INSERT INTO users (full_name, email, phone) 
VALUES ('Duplicate Test User', 'ayham.ahmad@example.com', '+962790000000');


-- ----------------------------------------------------------------------------
-- TEST 2: Insert product with negative price
-- Constraint: CHECK (price > 0) -> chk_products_price
-- ----------------------------------------------------------------------------
INSERT INTO products (category_id, name, price, quantity_stock, sku) 
VALUES (1, 'Negative Price Laptop', -499.99, 10, 'TEST-NEG-PRICE');


-- ----------------------------------------------------------------------------
-- TEST 3: Insert product with negative quantity_stock
-- Constraint: CHECK (quantity_stock >= 0) -> chk_products_quantity_stock
-- ----------------------------------------------------------------------------
INSERT INTO products (category_id, name, price, quantity_stock, sku) 
VALUES (1, 'Negative Stock Laptop', 750.00, -5, 'TEST-NEG-STOCK');


-- ----------------------------------------------------------------------------
-- TEST 4: Create order for a non-existent user_id
-- Constraint: FOREIGN KEY (user_id) REFERENCES users(id) -> fk_orders_user
-- ----------------------------------------------------------------------------
INSERT INTO orders (user_id, status, total_amount, shipping_address) 
VALUES (999999, 'pending', 100.00, 'Ghost Address, Amman');


-- ----------------------------------------------------------------------------
-- TEST 5: Add item to non-existent order_id
-- Constraint: FOREIGN KEY (order_id) REFERENCES orders(id) -> fk_items_order_order
-- ----------------------------------------------------------------------------
INSERT INTO items_order (order_id, product_id, quantity, price_unit) 
VALUES (888888, 1, 1, 1250.00);


-- ----------------------------------------------------------------------------
-- TEST 6: Add items_order record with zero quantity
-- Constraint: CHECK (quantity > 0) -> chk_items_order_quantity
-- ----------------------------------------------------------------------------
INSERT INTO items_order (order_id, product_id, quantity, price_unit) 
VALUES (1, 4, 0, 280.00);


-- ----------------------------------------------------------------------------
-- TEST 7: Duplicate product entry inside the same order
-- Constraint: UNIQUE (order_id, product_id) -> uq_items_order_order_product
-- ----------------------------------------------------------------------------
INSERT INTO items_order (order_id, product_id, quantity, price_unit) 
VALUES (1, 1, 1, 1250.00);


-- ----------------------------------------------------------------------------
-- TEST 8: Insert order with invalid status value
-- Constraint: CHECK (status IN ('pending', 'confirmed', ...)) -> chk_orders_status
-- ----------------------------------------------------------------------------
INSERT INTO orders (user_id, status, total_amount, shipping_address) 
VALUES (2, 'EXPIRED_STATUS', 150.00, 'Amman');


-- ----------------------------------------------------------------------------
-- TEST 9: Insert payment with negative amount
-- Constraint: CHECK (amount > 0) -> chk_payments_amount
-- ----------------------------------------------------------------------------
INSERT INTO payments (order_id, payment_method, payment_status, amount) 
VALUES (6, 'card', 'pending', -150.00);


-- ----------------------------------------------------------------------------
-- TEST 10: Delete a category linked to existing products
-- Constraint: FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT -> fk_products_category
-- ----------------------------------------------------------------------------
DELETE FROM categories WHERE id = 1;
