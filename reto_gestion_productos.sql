CREATE DATABASE IF NOT EXISTS tienda;

USE tienda;

-- Crea la tabla 'productos' con restricciones de integridad básicas
CREATE TABLE IF NOT EXISTS productos (
	producto_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150),
	precio FLOAT NOT NULL DEFAULT 0.0,
    stock INT
);


-- Insertar productos 
-- Inserta un lote inicial de productos. 
-- Se omite 'producto_id' para que MySQL asigne los IDs automáticamente del 1 al 6.
-- Se usan comillas simples ('') siguiendo el estándar SQL.
INSERT INTO productos(producto_id, nombre, precio, stock) VALUES
(1, "Producto A", 10.00, 20),
(2, "Producto B", 15.00, 15),
(3, "Producto C", 20.00, 30),
(4, "Producto D", 2.55, 25),
(5, "Producto E", 32.5, 32),
(6, "Producto F", 10.5, 40)
;

-- Procedimiento para modificar únicamente el precio de un producto específico
CREATE PROCEDURE insertar_producto (
IN p_name VARCHAR(100),
IN p_price FLOAT,
IN p_stock INT
)
BEGIN
	INSERT INTO productos (nombre, precio, stock ) VALUES
    (p_name, p_price, p_stock)
END $$
DELIMITER ;

CALL insertar_producto("Producto G", 10.5, 40);

-- Procedimiento de consulta: devuelve los productos cuyo inventario esté por debajo del umbral
CREATE PROCEDURE actualizar_producto (
IN p_id INT ,
IN p_price FLOAT
)
BEGIN
	UPDATE productos
    SET 
    precio = p_price
    WHERE producto_id = p_id
END $$
DELIMITER ;

CALL actualizar_producto(1, 15.00);

-- Procedimiento que traera el stock dado de todos los productos dependiendo del parametro p_stock
DELIMITER $$
CREATE PROCEDURE revisar_stock (
IN p_stock INT
)
BEGIN
	SELECT * FROM productos WHERE stock < p_stock;
END $$
DELIMITER ;

CALL revisar_stock(20);

