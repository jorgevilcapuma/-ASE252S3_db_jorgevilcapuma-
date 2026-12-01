-- BASE DE DATOS: SISTEMA DE ENVIOS

CREATE DATABASE bd_envios
GO
USE bd_envios
GO

CREATE TABLE person (
    person_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    document VARCHAR(15) NOT NULL UNIQUE,
    phone_number VARCHAR(15),
    address VARCHAR(100),
    status INT NOT NULL DEFAULT 1 CHECK (status IN (0,1))  -- 1 activo, 0 inactivo
)
GO

CREATE TABLE shipping_status (
    status_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(100)
)
GO

CREATE TABLE shipment (
    shipment_id INT IDENTITY(1,1) PRIMARY KEY,
    tracking_code VARCHAR(30) NOT NULL UNIQUE,
    sender_id INT NOT NULL,
    recipient_id INT NOT NULL,
    package_name VARCHAR(100) NOT NULL,
    package_weight DECIMAL(10,2) NOT NULL CHECK (package_weight > 0),
    service_type VARCHAR(50) NOT NULL,
    delivery_address VARCHAR(100) NOT NULL,
    record_date DATETIME NOT NULL DEFAULT GETDATE(),
    status_id INT NOT NULL,
    CONSTRAINT fk_shipment_sender FOREIGN KEY (sender_id) REFERENCES person(person_id),
    CONSTRAINT fk_shipment_recipient FOREIGN KEY (recipient_id) REFERENCES person(person_id),
    CONSTRAINT fk_shipment_status FOREIGN KEY (status_id) REFERENCES shipping_status(status_id)
)
GO

-- INSERTS

INSERT INTO person (name, document, phone_number, address) VALUES
('Carlos Ramirez', '1023456789', '3104567890', 'Cra 15 #45-20 Bogota'),
('Laura Gomez', '1034567890', '3125678901', 'Calle 80 #20-15 Bogota'),
('Andres Torres', '1045678901', '3156789012', 'Av 68 #12-30 Bogota'),
('Maria Lopez', '1056789012', '3007890123', 'Calle 10 #5-40 Medellin'),
('Jorge Herrera', '1067890123', '3018901234', 'Cra 50 #30-10 Medellin'),
('Paola Castro', '1078901234', '3209012345', 'Calle 5 #38-25 Cali'),
('Felipe Moreno', '1089012345', '3110123456', 'Av 6N #25-60 Cali'),
('Diana Rojas', '1090123456', '3141234567', 'Cra 43 #70-12 Barranquilla'),
('Sergio Vargas', '1001234567', '3162345678', 'Calle 36 #14-50 Bucaramanga'),
('Natalia Ruiz', '1012345678', '3173456789', 'Cra 7 #22-18 Pereira'),
('Camilo Diaz', '1024681357', '3184567890', 'Calle 19 #8-33 Cartagena')
GO

INSERT INTO shipping_status (name, description) VALUES
('Registrado', 'El envio fue registrado'),
('En bodega', 'El paquete esta en la bodega de origen'),
('En transito', 'El paquete va en camino'),
('Entregado', 'El paquete fue entregado al destinatario'),
('Devuelto', 'El paquete fue devuelto al remitente')
GO

INSERT INTO shipment (tracking_code, sender_id, recipient_id, package_name, package_weight, service_type, delivery_address, status_id) VALUES
('ENV0001', 1, 4, 'Ropa', 2.50, 'Estandar', 'Calle 10 #5-40 Medellin', 3),
('ENV0002', 2, 6, 'Libros', 4.00, 'Express', 'Calle 5 #38-25 Cali', 4),
('ENV0003', 3, 8, 'Celular', 0.80, 'Express', 'Cra 43 #70-12 Barranquilla', 1),
('ENV0004', 5, 1, 'Documentos', 0.30, 'Estandar', 'Cra 15 #45-20 Bogota', 2),
('ENV0005', 7, 9, 'Zapatos', 1.50, 'Estandar', 'Calle 36 #14-50 Bucaramanga', 3),
('ENV0006', 10, 2, 'Portatil', 3.20, 'Express', 'Calle 80 #20-15 Bogota', 4),
('ENV0007', 4, 11, 'Juguetes', 5.00, 'Estandar', 'Calle 19 #8-33 Cartagena', 5)
GO

-- MODIFICACION

UPDATE person SET phone_number = '3109998877' WHERE person_id = 3
GO

UPDATE shipment SET status_id = 4 WHERE tracking_code = 'ENV0001'
GO

-- ELIMINACION LOGICA (no se borra, se pone inactivo)

UPDATE person SET status = 0 WHERE person_id = 11
GO

-- LISTADOS

-- personas activas
SELECT * FROM person WHERE status = 1
GO

-- personas inactivas
SELECT * FROM person WHERE status = 0
GO

-- CONSULTA CON JOIN

SELECT shipment.tracking_code, shipment.package_name, person.name AS remitente
FROM shipment
INNER JOIN person ON shipment.sender_id = person.person_id
GO
