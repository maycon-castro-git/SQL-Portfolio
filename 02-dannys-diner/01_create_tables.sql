-- TABELA DE PRODUTOS
CREATE TABLE IF NOT EXISTS menu (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL
);

-- TABELA DE MEMBROS
CREATE TABLE IF NOT EXISTS members (
    customer_id CHAR(1) PRIMARY KEY,
    join_date DATE NOT NULL
);

-- TABELA DE VENDAS
CREATE TABLE IF NOT EXISTS sales (
    customer_id CHAR(1) NOT NULL,
    order_date DATE NOT NULL,
    product_id INTEGER NOT NULL,
    FOREIGN KEY (product_id) REFERENCES menu(product_id)
);




