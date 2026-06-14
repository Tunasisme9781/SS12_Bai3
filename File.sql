CREATE SCHEMA ss12_bai3;

CREATE TABLE ss12_bai3.products (
                                    product_id SERIAL PRIMARY KEY,
                                    name VARCHAR(50) NOT NULL,
                                    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE ss12_bai3.sales (
                                 sale_id SERIAL PRIMARY KEY,
                                 product_id INT NOT NULL REFERENCES ss12_bai3.products(product_id),
                                 quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO ss12_bai3.products(name, stock)
VALUES
    ('Laptop', 10),
    ('Mouse', 20),
    ('Keyboard', 5);

CREATE OR REPLACE FUNCTION update_stock()
    RETURNS TRIGGER
AS $$
BEGIN
    UPDATE ss12_bai3.products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_stock
    AFTER INSERT
    ON ss12_bai3.sales
    FOR EACH ROW
EXECUTE FUNCTION update_stock();

INSERT INTO ss12_bai3.sales(product_id, quantity)
VALUES (1, 3);

SELECT * FROM ss12_bai3.products;

SELECT * FROM ss12_bai3.sales;