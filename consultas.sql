pragma foreign_keys = on;

Create table IF NOT EXISTS PRODUCTOS(
id_producto INTEGER PRIMARY KEY,
nombre Text NOT NULL,
descripcion TEXT,
precios INTEGER NOT NULL,
EXISTENCIAS INTEGER NOT NULL
);

create table IF NOT EXISTS compras(
id_compra integer primary key,
detalle text not null,
cantidad integer not null,
costo_unitario integer not null,
fecha text not null,
total integer NOT NULL
);

create table IF NOT exists ventas(
id_ventas integer primary key,
detalle TEXT not null,
cantidad INTEGER NOT NULL,
precio_unitario INTEGER NOT NULL,
fecha text not null,
total INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS VENTAS_PRODUCTOS(
PRODUCTOS_id INTEGER NOT NULL,
VENTAS_id INTEGER NOT NULL,
FOREIGN KEY (PRODUCTOS_id) REFERENCES PRODUCTOS(id_producto),
FOREIGN KEY (VENTAS_id) REFERENCES ventas(id_ventas),
PRIMARY KEY (PRODUCTOS_id, VENTAS_id)
);

CREATE TABLE IF NOT EXISTS COMPRAS_PRODUCTOS(
producto_id INTEGER NOT NULL,
compras_id INTEGER NOT NULL,
FOREIGN KEY(producto_id) REFERENCES PRODUCTOS(id_producto),
FOREIGN KEY(compras_id) REFERENCES compras(id_compra),
PRIMARY KEY(producto_id, compras_id)
);



INSERT INTO PRODUCTOS
('nombre', 'descripcion', 'precios', 'EXISTENCIAS')
VALUES
( 'Laptop HP', 'Laptop para oficina y estudios', 35000, 10),
( 'Mouse Logitech', 'Mouse inalambrico', 1200, 25),
( 'Teclado mecanico', 'Teclado RGB gamer', 2500, 15),
( 'Monitor Samsung', 'Monitor de 24 pulgadas', 14500, 8),
( 'Impresora Epson', 'Impresora multifuncional', 11000, 6);



INSERT INTO compras
('detalle', 'cantidad', 'costo_unitario', 'fecha', 'total')
VALUES
('Compra de laptops', 2, 30000, '2026-11-01', 60000),
('Compra de mouse', 10, 800, '2026-11-02', 8000),
('Compra de teclados', 5, 1800, '2026-11-03', 9000),
('Compra de monitores', 3, 12000, '2026-11-04', 36000),
('Compra de impresoras', 2, 9000, '2026-11-05', 18000);




INSERT INTO ventas
('detalle', 'cantidad', 'precio_unitario', 'fecha', 'total')
VALUES
('Venta de laptop HP', 1, 35000, '2026-11-06', 35000),
('Venta de mouse Logitech', 2, 1200, '2026-11-07', 2400),
('Venta de teclado mecanico', 1, 2500, '2026-11-08', 2500),
('Venta de monitor Samsung', 1, 14500, '2026-11-09', 14500),
('Venta de impresora Epson', 1, 11000, '2026-11-10', 11000);



INSERT INTO VENTAS_PRODUCTOS
(PRODUCTOS_id, VENTAS_id)
VALUES
(1, 1),
(1, 2),
(3, 3),
(4, 4),
(5, 4);


INSERT INTO COMPRAS_PRODUCTOS
(producto_id, compras_id)
VALUES
(1, 1),
(2, 3),
(3, 3),
(5, 4),
(5, 5);

SELECT 
nombre,
descripcion,
precio,
existencia AS PRODUCTOS
FROM VENTAS_PRODUCTOS  
INNER JOIN ventas ON
VENTAS_PRODUCTOS.ventas_id = ventas.idventas
INNER JOIN PRODUCTOS ON
VENTAS_PRODUCTOS.PRODUCTOS_id = PRODUCTOS.id_producto;
