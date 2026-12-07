DROP DATABASE agencia_viajes
GO
CREATE DATABASE agencia_viajes
GO
USE DATABASE agencia_viajes
GO
CREATE TABLE pais (
    id_pais      INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL,
    codigo_iso   CHAR(2)     NOT NULL,
    CONSTRAINT uq_pais_nombre UNIQUE (nombre),
    CONSTRAINT uq_pais_iso    UNIQUE (codigo_iso)
)
GO
CREATE TABLE destino (
    id_destino   INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(80)  NOT NULL,
    id_pais      INT          NOT NULL,
    descripcion  VARCHAR(255),
    CONSTRAINT fk_destino_pais FOREIGN KEY (id_pais) REFERENCES pais (id_pais)
)
GO
CREATE TABLE hotel (
    id_hotel     INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(80)  NOT NULL,
    id_destino   INT          NOT NULL,
    categoria    INT          NOT NULL DEFAULT 3,
    precio_noche DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_hotel_destino FOREIGN KEY (id_destino) REFERENCES destino (id_destino)
)
GO
CREATE TABLE paquete (
    id_paquete    INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    id_hotel      INT          NOT NULL,
    duracion_dias INT          NOT NULL,
    precio_base   DECIMAL(10,2) NOT NULL,
    estado        VARCHAR(15)  NOT NULL DEFAULT 'Activo',
    CONSTRAINT fk_paquete_hotel FOREIGN KEY (id_hotel) REFERENCES hotel (id_hotel)
)
GO
CREATE TABLE cliente (
    id_cliente     INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(60)  NOT NULL,
    apellido       VARCHAR(60)  NOT NULL,
    email          VARCHAR(100) NOT NULL,
    fecha_registro DATE         NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_cliente_email UNIQUE (email)
)
GO
CREATE TABLE telefono (
    id_telefono INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente  INT         NOT NULL,
    numero      VARCHAR(20) NOT NULL,
    tipo        VARCHAR(15) NOT NULL DEFAULT 'Movil',
    CONSTRAINT fk_telefono_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
)
GO
CREATE TABLE empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(60)  NOT NULL,
    apellido    VARCHAR(60)  NOT NULL,
    cargo       VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL,
    CONSTRAINT uq_empleado_email UNIQUE (email)
)
GO
CREATE TABLE metodo_pago (
    id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(40) NOT NULL,
    CONSTRAINT uq_metodo_pago_nombre UNIQUE (nombre)
)
GO
CREATE TABLE reserva (
    id_reserva    INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente    INT         NOT NULL,
    id_empleado   INT         NOT NULL,
    fecha_reserva DATE        NOT NULL DEFAULT CURRENT_DATE,
    fecha_viaje   DATE        NOT NULL,
    estado        VARCHAR(15) NOT NULL DEFAULT 'Pendiente',
    CONSTRAINT fk_reserva_cliente  FOREIGN KEY (id_cliente)  REFERENCES cliente (id_cliente),
    CONSTRAINT fk_reserva_empleado FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado)
)
GO
CREATE TABLE detalle_reserva (
    id_reserva      INT NOT NULL,
    id_paquete      INT NOT NULL,
    cantidad        INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_detalle_reserva PRIMARY KEY (id_reserva, id_paquete),
    CONSTRAINT fk_detalle_reserva FOREIGN KEY (id_reserva) REFERENCES reserva (id_reserva),
    CONSTRAINT fk_detalle_paquete FOREIGN KEY (id_paquete) REFERENCES paquete (id_paquete)
)
GO
CREATE TABLE pago (
    id_pago        INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva     INT NOT NULL,
    id_metodo_pago INT NOT NULL,
    monto          DECIMAL(10,2) NOT NULL,
    fecha_pago     DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_pago_reserva FOREIGN KEY (id_reserva)     REFERENCES reserva (id_reserva),
    CONSTRAINT fk_pago_metodo  FOREIGN KEY (id_metodo_pago) REFERENCES metodo_pago (id_metodo_pago)
)
GO
CREATE INDEX idx_destino_pais       ON destino (id_pais)
GO
CREATE INDEX idx_hotel_destino      ON hotel (id_destino)
GO
CREATE INDEX idx_paquete_hotel      ON paquete (id_hotel)
GO
CREATE INDEX idx_telefono_cliente   ON telefono (id_cliente)
GO
CREATE INDEX idx_reserva_cliente    ON reserva (id_cliente)
GO
CREATE INDEX idx_reserva_empleado   ON reserva (id_empleado)
GO
CREATE INDEX idx_reserva_fechaviaje ON reserva (fecha_viaje)
GO
CREATE INDEX idx_detalle_paquete    ON detalle_reserva (id_paquete)
GO
CREATE INDEX idx_pago_reserva       ON pago (id_reserva)
GO
CREATE INDEX idx_pago_metodo        ON pago (id_metodo_pago)
GO
CREATE INDEX idx_cliente_apellido   ON cliente (apellido, nombre)
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Honduras','HN')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Guatemala','GT')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('El Salvador','SV')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Costa Rica','CR')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Panama','PA')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Mexico','MX')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Nicaragua','NI')
GO
INSERT INTO pais (nombre,codigo_iso) VALUES ('Belice','BZ')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Roatan',1,'Isla caribena con arrecife de coral y playas de arena blanca')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Copan Ruinas',1,'Sitio arqueologico maya declarado Patrimonio de la Humanidad')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('La Ceiba',1,'Puerta de entrada a Pico Bonito y a las Islas de la Bahia')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Tela',1,'Playas del Caribe y jardin botanico Lancetilla')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Utila',1,'Isla famosa por el buceo y el avistamiento de tiburon ballena')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Antigua Guatemala',2,'Ciudad colonial rodeada de volcanes')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Flores y Tikal',2,'Isla en el lago Peten Itza y acceso a las ruinas de Tikal')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('El Tunco',3,'Playa de surf en la costa del Pacifico salvadoreno')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('La Fortuna',4,'Volcan Arenal, aguas termales y cataratas')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Manuel Antonio',4,'Parque nacional con playas y vida silvestre')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Ciudad de Panama',5,'Canal de Panama y casco antiguo')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Bocas del Toro',5,'Archipielago caribeno con playas y snorkel')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Cancun',6,'Zona hotelera con playas y cenotes cercanos')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('Granada',7,'Ciudad colonial a orillas del lago Cocibolca')
GO
INSERT INTO destino (nombre,id_pais,descripcion) VALUES ('San Pedro',8,'Isla Ambergris Caye con la segunda barrera de coral mas grande del mundo')
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Bahia Azul',1,4,95.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Casa Maya',2,3,60.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Pico Verde',3,3,55.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Costa Tela',4,4,85.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hostal Isla Coral',5,2,40.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Santa Catalina',6,4,110.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Lago Peten',7,3,70.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Olas del Tunco',8,3,65.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Volcan Arenal',9,5,180.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Selva y Mar',10,4,130.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Canal Plaza',11,5,150.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Cayo Palma',12,3,90.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Playa Caribe',13,5,200.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Casa Colonial',14,4,100.0)
GO
INSERT INTO hotel (nombre,id_destino,categoria,precio_noche) VALUES ('Hotel Barrera del Coral',15,4,140.0)
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Roatan Todo Incluido',1,5,650.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Ruta Maya Copan',2,3,320.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Aventura Pico Bonito',3,4,380.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Escapada a Tela',4,3,290.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Buceo en Utila',5,4,420.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Antigua Colonial',6,4,540.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Tikal Misterioso',7,5,610.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Surf en El Tunco',8,3,260.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Arenal Aventura',9,5,980.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Manuel Antonio Natural',10,6,1100.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Canal y Ciudad de Panama',11,4,870.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Bocas del Toro Snorkel',12,5,720.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Cancun Premium',13,6,1450.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Granada Cultural',14,4,480.0,'Activo')
GO
INSERT INTO paquete (nombre,id_hotel,duracion_dias,precio_base,estado) VALUES ('Belice Barrera de Coral',15,5,990.0,'Inactivo')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Carlos','Mejia','carlos.mejia@correo.hn','2026-01-10')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Maria','Lopez','maria.lopez@correo.hn','2026-02-03')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Jose','Martinez','jose.martinez@correo.hn','2026-02-20')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Ana','Garcia','ana.garcia@correo.hn','2026-03-15')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Luis','Rodriguez','luis.rodriguez@correo.hn','2026-04-02')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Sofia','Perez','sofia.perez@correo.hn','2026-04-28')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Pedro','Flores','pedro.flores@correo.hn','2026-05-19')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Laura','Sanchez','laura.sanchez@correo.hn','2026-06-07')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Miguel','Torres','miguel.torres@correo.hn','2026-07-01')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Claudia','Reyes','claudia.reyes@correo.hn','2026-07-22')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Diego','Ramos','diego.ramos@correo.hn','2026-08-12')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Valeria','Pineda','valeria.pineda@correo.hn','2026-09-05')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Fernando','Cruz','fernando.cruz@correo.hn','2026-09-30')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Gabriela','Mendoza','gabriela.mendoza@correo.hn','2026-10-18')
GO
INSERT INTO cliente (nombre,apellido,email,fecha_registro) VALUES ('Oscar','Aguilar','oscar.aguilar@correo.hn','2026-11-09')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (1,'9907-1131','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (2,'9914-1262','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (3,'9921-1393','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (4,'9928-1524','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (5,'9935-1655','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (6,'9942-1786','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (7,'9949-1917','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (8,'9956-2048','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (9,'9963-2179','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (10,'9970-2310','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (11,'9977-2441','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (12,'9984-2572','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (13,'9991-2703','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (14,'9998-2834','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (15,'91005-2965','Movil')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (1,'2201-3077','Casa')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (4,'2204-3308','Casa')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (7,'2207-3539','Casa')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (10,'2210-3770','Casa')
GO
INSERT INTO telefono (id_cliente,numero,tipo) VALUES (13,'2213-4001','Casa')
GO
INSERT INTO empleado (nombre,apellido,cargo,email) VALUES ('Andrea','Castillo','Agente de ventas','andrea.castillo@agencia.hn')
GO
INSERT INTO empleado (nombre,apellido,cargo,email) VALUES ('Roberto','Zelaya','Agente de ventas','roberto.zelaya@agencia.hn')
GO
INSERT INTO empleado (nombre,apellido,cargo,email) VALUES ('Karla','Moncada','Gerente','karla.moncada@agencia.hn')
GO
INSERT INTO empleado (nombre,apellido,cargo,email) VALUES ('Daniel','Funes','Agente de ventas','daniel.funes@agencia.hn')
GO
INSERT INTO empleado (nombre,apellido,cargo,email) VALUES ('Lucia','Banegas','Contadora','lucia.banegas@agencia.hn')
GO
INSERT INTO metodo_pago (nombre) VALUES ('Efectivo')
GO
INSERT INTO metodo_pago (nombre) VALUES ('Tarjeta de credito')
GO
INSERT INTO metodo_pago (nombre) VALUES ('Tarjeta de debito')
GO
INSERT INTO metodo_pago (nombre) VALUES ('Transferencia bancaria')
GO
INSERT INTO metodo_pago (nombre) VALUES ('Deposito bancario')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (1,1,'2026-10-01','2027-01-15','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (2,2,'2026-10-05','2027-01-20','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (3,1,'2026-10-10','2027-02-05','Pendiente')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (4,4,'2026-10-12','2027-02-14','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (5,2,'2026-10-15','2027-03-01','Cancelada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (6,1,'2026-10-20','2027-03-10','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (7,4,'2026-10-25','2027-03-22','Pendiente')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (8,2,'2026-11-01','2027-04-02','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (9,1,'2026-11-03','2027-04-12','Pendiente')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (10,4,'2026-11-08','2027-04-25','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (11,2,'2026-11-12','2027-05-05','Cancelada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (12,1,'2026-11-15','2027-05-18','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (13,4,'2026-11-20','2027-06-01','Pendiente')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (14,2,'2026-11-25','2027-06-15','Pagada')
GO
INSERT INTO reserva (id_cliente,id_empleado,fecha_reserva,fecha_viaje,estado) VALUES (15,1,'2026-11-30','2027-07-01','Pendiente')
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (1,1,2,650.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (2,2,1,320.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (2,3,1,380.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (3,6,2,540.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (4,9,2,980.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (5,13,2,1450.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (6,4,3,290.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (7,7,2,610.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (7,8,2,260.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (8,10,1,1100.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (9,11,2,870.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (10,5,2,420.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (11,12,2,720.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (12,14,2,480.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (13,1,1,650.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (13,5,1,420.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (14,2,4,320.0)
GO
INSERT INTO detalle_reserva (id_reserva,id_paquete,cantidad,precio_unitario) VALUES (15,6,1,540.0)
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (1,2,650.0,'2026-10-01')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (1,4,650.0,'2026-10-01')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (2,3,700.0,'2026-10-05')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (3,1,324.0,'2026-10-10')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (4,4,980.0,'2026-10-12')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (4,4,980.0,'2026-10-12')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (6,1,870.0,'2026-10-20')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (7,1,522.0,'2026-10-25')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (8,2,550.0,'2026-11-01')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (8,4,550.0,'2026-11-01')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (9,1,522.0,'2026-11-03')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (10,5,840.0,'2026-11-08')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (12,3,480.0,'2026-11-15')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (12,4,480.0,'2026-11-15')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (13,1,321.0,'2026-11-20')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (14,4,640.0,'2026-11-25')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (14,4,640.0,'2026-11-25')
GO
INSERT INTO pago (id_reserva,id_metodo_pago,monto,fecha_pago) VALUES (15,1,162.0,'2026-11-30')
GO
