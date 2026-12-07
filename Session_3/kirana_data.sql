-- ============================================================================
-- Session 3: INSERT, UPDATE & DELETE
-- Fictional Kirana Store: Shreeji Kirana & General Store (kirana_db)
-- Database Engine: MySQL
-- ============================================================================

USE kirana_db;

-- Clean existing rows if re-running from scratch
DELETE FROM products WHERE product_id > 0;
DELETE FROM suppliers WHERE supplier_id > 0;

-- ----------------------------------------------------------------------------
-- TASK 1: Insert 1st product explicitly, then 24 more in a single multi-row INSERT
-- Constraints:
--   * At least 5 categories (including 'Oils')
--   * unit_price between 10 and 400
--   * stock_qty between 0 and 200 (include some 0 stock rows for Task 3)
--   * supplier_id between 1 and 6
--   * Exactly 4 products with expiry_date before '2026-01-01'
-- ----------------------------------------------------------------------------

-- Single-row INSERT with explicit column list (Product 1)
INSERT INTO products (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES (1, 'Fortune Sunlite Sunflower Oil 1L', 'Oils', 145.00, 80, '2026-11-15', 1);

-- Multi-row INSERT with explicit column list (Products 2 to 25 -> 24 rows)
INSERT INTO products (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
    (2,  'Saffola Gold Blended Oil 1L',         'Oils',       185.00,  45, '2026-12-10', 1),
    (3,  'Engine Mustard Oil 1L',               'Oils',       160.00,   0, '2026-10-20', 2),
    (4,  'Gulab Groundnut Oil 1L',              'Oils',       195.00,  60, '2027-01-15', 1),
    (5,  'India Gate Basmati Rice 1kg',         'Grains',     125.00, 120, '2027-03-01', 2),
    (6,  'Aashirvaad Shudh Chakki Atta 5kg',    'Grains',     245.00,  90, '2026-09-30', 2),
    (7,  'Toor Dal Unpolished 1kg',             'Pulses',     165.00,  75, '2026-12-25', 3),
    (8,  'Moong Dal Yellow 1kg',                'Pulses',     130.00,   0, '2026-11-05', 3),
    (9,  'Chana Dal Premium 1kg',               'Pulses',     110.00,  55, '2027-02-18', 3),
    (10, 'Amul Taaza Toned Milk 1L',            'Dairy',       72.00, 150, '2026-08-20', 4),
    (11, 'Amul Butter Pasteurised 500g',        'Dairy',      275.00,  40, '2026-09-12', 4),
    (12, 'Amul Processed Cheese Block 400g',    'Dairy',      240.00,  35, '2025-11-15', 4), -- Expired #1
    (13, 'Everest Turmeric Powder 200g',        'Spices',      68.00, 110, '2027-04-10', 5),
    (14, 'Everest Kashmiri Lal Mirch 200g',     'Spices',      95.00,   0, '2027-01-22', 5),
    (15, 'MDH Garam Masala 100g',               'Spices',      88.00,  65, '2025-12-05', 5), -- Expired #2
    (16, 'Tata Salt Iodized 1kg',               'Spices',      28.00, 200, '2028-01-01', 2),
    (17, 'Parle-G Gold Biscuits 250g',          'Snacks',      35.00, 180, '2026-10-15', 6),
    (18, 'Britannia Good Day Cashew 200g',      'Snacks',      45.00, 140, '2025-10-20', 6), -- Expired #3
    (19, 'Haldiram Aloo Bhujia 400g',           'Snacks',      98.00,  85, '2026-09-25', 6),
    (20, 'Maggi 2-Minute Noodles 280g',         'Snacks',      56.00,   0, '2026-11-30', 6),
    (21, 'Red Label Natural Care Tea 500g',     'Beverages',  265.00,  50, '2027-02-28', 5),
    (22, 'Nescafe Classic Coffee Jar 100g',     'Beverages',  340.00,  30, '2027-05-12', 5),
    (23, 'Bournvita Health Drink 500g',         'Beverages',  235.00,  42, '2025-12-28', 4), -- Expired #4
    (24, 'Surf Excel Easy Wash Detergent 1kg',  'Household',  138.00,  95, '2028-03-15', 1),
    (25, 'Vim Dishwash Liquid Gel 750ml',       'Household',  155.00,  70, '2028-02-10', 1);

-- Confirm total product count is 25
SELECT COUNT(*) AS total_products FROM products;

-- ----------------------------------------------------------------------------
-- TASK 2: Add 6 suppliers in one multi-row INSERT with explicit column names
-- Constraints:
--   * supplier_id 1 to 6
--   * 5 different cities
--   * credit_days between 0 and 45
--   * last_delivery_date in 2026
-- ----------------------------------------------------------------------------
INSERT INTO suppliers (supplier_id, supplier_name, city, credit_days, last_delivery_date)
VALUES
    (1, 'Adani Wilmar Distributors',   'Ahmedabad',  30, '2026-11-28'),
    (2, 'Shree Balaji Agro Foods',     'Surat',      15, '2026-11-25'),
    (3, 'Khodiyar Pulses & Grains',    'Rajkot',     20, '2026-11-20'),
    (4, 'Anand Dairy Supply Agency',   'Anand',       7, '2026-12-02'),
    (5, 'Gujarat Spice & Tea Traders', 'Vadodara',   45, '2026-11-18'),
    (6, 'Metro FMCG Wholesale Hub',    'Ahmedabad',  10, '2026-12-01');

-- Confirm total supplier count is 6
SELECT COUNT(*) AS total_suppliers FROM suppliers;

-- ----------------------------------------------------------------------------
-- TASK 3: Three UPDATE statements to prepare the store for Diwali
-- Constraint: Run a SELECT with the exact same WHERE clause before each UPDATE
-- ----------------------------------------------------------------------------

-- Update 1: Raise unit_price by 8% for the 'Oils' category
SELECT product_id, product_name, category, unit_price
FROM products
WHERE category = 'Oils';

UPDATE products
SET unit_price = ROUND(unit_price * 1.08, 2)
WHERE product_id > 0 AND category = 'Oils';

-- Update 2: Set stock_qty to 100 for every product whose stock_qty is 0
SELECT product_id, product_name, stock_qty
FROM products
WHERE stock_qty = 0;

UPDATE products
SET stock_qty = 100
WHERE product_id > 0 AND stock_qty = 0;

-- Update 3: Change the city of one supplier (supplier_id = 6 -> 'Gandhinagar')
SELECT supplier_id, supplier_name, city
FROM suppliers
WHERE supplier_id = 6;

UPDATE suppliers
SET city = 'Gandhinagar'
WHERE supplier_id = 6;

-- ----------------------------------------------------------------------------
-- TASK 4: Delete the 4 expired products (expiry_date < '2026-01-01')
-- ----------------------------------------------------------------------------

-- Step 1: SELECT with the same WHERE clause first (confirms 4 rows)
SELECT product_id, product_name, category, expiry_date
FROM products
WHERE expiry_date < '2026-01-01';

-- Step 2: DELETE expired products (safe update compatible)
DELETE FROM products
WHERE product_id > 0 AND expiry_date < '2026-01-01';

-- Step 3: Confirm remaining product count is 21
SELECT COUNT(*) AS remaining_products FROM products;
