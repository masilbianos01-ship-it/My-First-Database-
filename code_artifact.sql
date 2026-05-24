--
-- 1. SQL Ερωτήματα για χρήσιμες αναφορές
--

-- Α) Πόσα χρήματα έφερε ο κάθε υπάλληλος από τις παραγγελίες του;
SELECT 
    e.first_name, 
    e.last_name, 
    SUM(o.total_amount) AS total_sales
FROM Employees e
JOIN Orders o ON e.employee_id = o.employee_id
GROUP BY e.employee_id;

-- Β) Ποιο προϊόν πουλάει περισσότερο (βάσει ποσότητας);
SELECT 
    p.name, 
    SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_sold DESC;

-- Γ) Λίστα παραγγελιών ανά πελάτη
SELECT 
    c.first_name, 
    c.last_name, 
    o.order_date, 
    o.total_amount, 
    o.status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

--
-- 2. SQL Trigger για την αυτόματη μείωση αποθέματος
--
-- Αυτό το trigger θα εκτελείται κάθε φορά που προστίθεται μια νέα γραμμή στον πίνακα Order_Items.
-- Θα μειώνει την ποσότητα (stock_quantity) στον πίνακα Products.

-- Σημείωση: Η σύνταξη των triggers μπορεί να διαφέρει ελαφρώς ανάλογα με τη βάση (MySQL, PostgreSQL, κλπ).
-- Αυτή είναι μια τυπική σύνταξη για MySQL:

DELIMITER //

CREATE TRIGGER after_order_item_insert
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    -- Μείωση του αποθέματος κατά την ποσότητα που παραγγέλθηκε
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END;
//

DELIMITER ;