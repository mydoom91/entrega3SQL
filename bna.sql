CREATE SCHEMA bna;
USE bna;

CREATE TABLE clientes ( 
id_cliente INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(50) NOT NULL,
dni CHAR(8) NOT NULL UNIQUE,
email VARCHAR(100) NOT NULL,
celular VARCHAR(20) NOT NULL
);

CREATE TABLE actividad (
id_actividad INT AUTO_INCREMENT PRIMARY KEY,
descripcion VARCHAR(50) NOT NULL
);

INSERT INTO actividad (descripcion) VALUES 
('Relacion de dependencia'),
('Monotributista'),
('Responsable inscripto');

CREATE TABLE bcra ( 
id_bcra INT AUTO_INCREMENT PRIMARY KEY,
situacion VARCHAR(20) NOT NULL
);

INSERT INTO bcra (situacion) VALUES
('Situacion 1'),
('Situacion 2'),
('Situacion 3'),
('Situacion 4'),
('Situacion 5');

CREATE TABLE productos ( 
id_producto INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL
);

INSERT INTO productos (nombre) VALUES
('Prestamo'),
('Tarjeta de credito'),
('Plazo Fijo');

CREATE TABLE clientes_productos ( 
id_cliente INT,
id_producto INT,
fecha_alta DATE,
ubicacion VARCHAR(50), -- modifique aca
PRIMARY KEY (id_cliente, id_producto),
FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

ALTER TABLE clientes   
ADD COLUMN id_actividad INT,
ADD FOREIGN KEY (id_actividad) REFERENCES Actividad (id_actividad);

ALTER TABLE clientes 
ADD COLUMN id_bcra INT,
ADD FOREIGN KEY (id_bcra) REFERENCES Bcra (id_bcra); 

-- ************ BASE DE CLIENTES ************

INSERT INTO clientes (nombre, apellido, dni, email, celular, id_actividad, id_bcra)
VALUES 
('Juan', 'Pérez', '12345678', 'juanperez@mail.com', '1122334455', 1, 1),
('María', 'López', '23456789', 'marialopez@mail.com', '1199887766', 2, 2),
('Carlos', 'García', '34567890', 'carlosg@mail.com', '1177554433', 3, 1),
('Lucía', 'Fernández', '45678901', 'luciaf@mail.com', '1166443322', 1, 3),
('Martín', 'Sánchez', '56789012', 'martins@mail.com', '1155332211', 2, 1),
('Sofía', 'Martínez', '67890123', 'sofia.martinez@mail.com', '1144556677', 1, 2),
('Diego', 'Ruiz', '78901234', 'diego.ruiz@mail.com', '1133445566', 2, 1),
('Valentina', 'Gómez', '89012345', 'valentina.gomez@mail.com', '1177665544', 3, 4),
('Mateo', 'Torres', '90123456', 'mateo.torres@mail.com', '1188997766', 1, 1),
('Camila', 'Romero', '11223344', 'camila.romero@mail.com', '1122113344', 2, 3),
('Agustín', 'Silva', '22334455', 'agustin.silva@mail.com', '1199223344', 1, 2),
('Florencia', 'Acosta', '33445566', 'florencia.acosta@mail.com', '1166778899', 3, 5),
('Tomás', 'Herrera', '44556677', 'tomas.herrera@mail.com', '1133557799', 2, 1),
('Julieta', 'Mendoza', '55667788', 'julieta.mendoza@mail.com', '1144665588', 1, 3),
('Lautaro', 'Vega', '66778899', 'lautaro.vega@mail.com', '1122994455', 3, 2),
('Martina', 'Castro', '77889900', 'martina.castro@mail.com', '1155993377', 2, 1),
('Nicolás', 'Ortiz', '88990011', 'nicolas.ortiz@mail.com', '1177445566', 1, 4),
('Carolina', 'Flores', '99001122', 'carolina.flores@mail.com', '1188332211', 3, 1),
('Gabriel', 'Morales', '10111213', 'gabriel.morales@mail.com', '1199112233', 2, 5),
('Antonella', 'Paz', '12131415', 'antonella.paz@mail.com', '1144332211', 1, 2);

INSERT INTO clientes_productos (id_cliente, id_producto, fecha_alta, ubicacion)
VALUES 
(1, 1, '2025-01-10','Godoy Cruz, Mendoza'),
(1, 2, '2025-02-04','Godoy Cruz, Mendoza'),
(2, 3, '2025-03-15','Maipu, Mendoza'),
(3, 2, '2025-04-25','Maipu, Mendoza'),
(4, 3, '2025-05-28','Las Heras, Mendoza'),
(6, 3, '2025-07-21','Las Heras, Mendoza'),
(7, 3, '2025-08-25','Godoy Cruz, Mendoza'),
(8, 3, '2025-09-11','Lujan de Cuyo, Mendoza');

-- ************ VIEWS ************

CREATE VIEW v_cliente_actividad_bcra AS 
SELECT
	c.id_cliente AS IDcliente,
    c.nombre AS Nombre,
    c.apellido AS Apellido,
    a.descripcion AS ActividadCliente
FROM clientes c
JOIN actividad a
	ON a.id_actividad = c.id_actividad
JOIN bcra b
	ON b.id_bcra = c.id_bcra;
    

CREATE VIEW v_datos_del_cliente AS
SELECT
	c.id_cliente,
    dni,
    CONCAT(c.nombre,' ', c.apellido) AS cliente,
    c.email,
    c.celular
FROM clientes c;


CREATE VIEW v_productos_del_cliente AS
SELECT
	c.id_cliente,
    CONCAT(c.nombre,' ',c.apellido) AS cliente,
    p.nombre AS producto,
    cp.fecha_alta,
    cp.ubicacion
FROM clientes_productos cp
INNER JOIN clientes c
	ON cp.id_cliente = c.id_cliente
INNER JOIN productos p
	ON cp.id_producto = p.id_producto;


CREATE VIEW v_clientes_varios_productos AS
SELECT
	c.id_cliente,
    CONCAT(c.nombre,' ',c.apellido) AS cliente,
	COUNT(cp.id_producto) AS cantidad_productos
FROM clientes c
INNER JOIN clientes_productos cp ON c.id_cliente = cp.id_cliente
GROUP BY c.id_cliente
HAVING COUNT(cp.id_producto) > 1;

CREATE VIEW v_clientes_antiguedad AS
SELECT
	c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    p.nombre AS producto,
    cp.fecha_alta,
	DATEDIFF(CURDATE(), cp.fecha_alta) AS dias_antiguedad
FROM clientes_productos cp
JOIN clientes c ON c.id_cliente = cp.id_cliente
JOIN productos p ON p.id_producto = cp.id_producto
WHERE DATEDIFF(CURDATE(), cp.fecha_alta) > 30;


-- ************ FUNCTIONS ************ 

DELIMITER // 
CREATE FUNCTION cliente_riesgoso(p_id_cliente INT)
RETURNS	VARCHAR(100)
DETERMINISTIC
BEGIN
	DECLARE situacion INT;
    
    SELECT id_bcra 
    INTO situacion 
    FROM clientes 
	WHERE id_cliente = p_id_cliente;
    
    IF situacion >= 3 THEN
		RETURN 'Cliente no apto para oferta de productos, situación 3 en adelante.';
    ELSEIF situacion = 2 THEN
		RETURN 'Cliente con situación 2, debera presentar libre deuda.';
	ELSE
		RETURN 'Cliente apto para oferta.';
	END IF;
END//
DELIMITER ;

DELIMITER // 
CREATE FUNCTION antiguedad_producto(p_id_cliente INT, p_id_producto INT)
RETURNS INT
DETERMINISTIC
BEGIN
DECLARE dias INT;
SELECT DATEDIFF(curdate(), fecha_alta) INTO dias
FROM clientes_productos
WHERE id_cliente = p_id_cliente AND id_producto = p_id_producto;

RETURN dias;
END//
DELIMITER ;

-- ************ AUDITORIA ************ 

CREATE TABLE auditoria (
id_auditoria INT AUTO_INCREMENT	PRIMARY KEY,
tabla_afectada VARCHAR(50),
accion VARCHAR(50),
id_registro INT,
descripcion TEXT,
fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ************ TRIGGERS ************ 

CREATE TRIGGER tr_cliente_insert
AFTER INSERT ON clientes
FOR EACH ROW 
INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
VALUES ('clientes', 'INSERT', NEW.id_cliente, CONCAT('Nuevo cliente agregado: ', NEW.nombre, ' ', NEW.apellido));

CREATE TRIGGER tr_producto_delete
AFTER DELETE ON productos
FOR EACH ROW
INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
VALUES ('clientes', 'DELETE', OLD.id_producto, CONCAT('Producto eliminado: ', OLD.nombre));

-- ************ SP ************ 

DELIMITER //
CREATE PROCEDURE sp_asignar_producto_cliente (
	IN p_id_cliente INT,
    IN p_id_producto INT
)
BEGIN
	INSERT INTO clientes_productos (id_cliente, id_producto)
    VALUES (p_id_cliente, p_id_producto);
    
    INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
	VALUES ('clientes_productos', 'ASIGNAR', p_id_cliente,
			CONCAT('Se asignó el producto', p_id_producto, ' al cliente ', p_id_cliente));
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE sp_baja_cliente (
	IN p_id_cliente INT
)
BEGIN
	DELETE FROM clientes_productos WHERE id_cliente = p_id_cliente;
    
	DELETE FROM clientes WHERE id_cliente = p_id_cliente;
    
    INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
    VALUES ('clientes', 'DELETE', p_id_cliente, CONCAT('Cliente dado de baja: p_id_cliente'));
END //
DELIMITER ;


-- ************ USUARIOS ************


/* Profe le dejo un test más directo:
******************************************************
views =>
v_cliente_actividad_bcra
v_datos_del_cliente
v_productos_del_cliente
v_clientes_varios_productos
v_clientes_antiguedad 

SELECT * FROM v_clientes_antiguedad;

sp =>
CALL sp_asignar_producto_cliente(2,1);
CALL sp_baja_cliente(20);

f() =>
SELECT cliente_riesgoso(1); 
SELECT antiguedad_producto(1,1);

auditoria =>
SELECT * FROM auditoria ORDER BY fecha DESC LIMIT 10;
******************************************************
*/
