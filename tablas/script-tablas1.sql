DROP TABLE pago
GO
DROP TABLE detalle_reserva
GO
DROP TABLE reserva
GO
DROP TABLE metodo_pago
GO
DROP TABLE empleado
GO
DROP TABLE telefono
GO
DROP TABLE cliente
GO
DROP TABLE paquete
GO
DROP TABLE hotel
GO
DROP TABLE destino
GO
DROP TABLE pais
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
    CONSTRAINT fk_hotel_destino FOREIGN KEY (id_destino) REFERENCES destino (id_destino),
    CONSTRAINT ck_hotel_categoria CHECK (categoria BETWEEN 1 AND 5),
    CONSTRAINT ck_hotel_precio    CHECK (precio_noche >= 0)
)
GO
CREATE TABLE paquete (
    id_paquete    INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    id_hotel      INT          NOT NULL,
    duracion_dias INT          NOT NULL,
    precio_base   DECIMAL(10,2) NOT NULL,
    estado        VARCHAR(15)  NOT NULL DEFAULT 'Activo',
    CONSTRAINT fk_paquete_hotel FOREIGN KEY (id_hotel) REFERENCES hotel (id_hotel),
    CONSTRAINT ck_paquete_dias   CHECK (duracion_dias > 0),
    CONSTRAINT ck_paquete_precio CHECK (precio_base >= 0),
    CONSTRAINT ck_paquete_estado CHECK (estado IN ('Activo','Inactivo'))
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
    CONSTRAINT fk_telefono_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
    CONSTRAINT ck_telefono_tipo CHECK (tipo IN ('Movil','Casa','Trabajo'))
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
    CONSTRAINT fk_reserva_empleado FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado),
    CONSTRAINT ck_reserva_estado CHECK (estado IN ('Pendiente','Pagada','Cancelada'))
)
GO
CREATE TABLE detalle_reserva (
    id_reserva      INT NOT NULL,
    id_paquete      INT NOT NULL,
    cantidad        INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_detalle_reserva PRIMARY KEY (id_reserva, id_paquete),
    CONSTRAINT fk_detalle_reserva FOREIGN KEY (id_reserva) REFERENCES reserva (id_reserva),
    CONSTRAINT fk_detalle_paquete FOREIGN KEY (id_paquete) REFERENCES paquete (id_paquete),
    CONSTRAINT ck_detalle_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_detalle_precio   CHECK (precio_unitario >= 0)
)
GO
CREATE TABLE pago (
    id_pago        INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva     INT NOT NULL,
    id_metodo_pago INT NOT NULL,
    monto          DECIMAL(10,2) NOT NULL,
    fecha_pago     DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_pago_reserva FOREIGN KEY (id_reserva)     REFERENCES reserva (id_reserva),
    CONSTRAINT fk_pago_metodo  FOREIGN KEY (id_metodo_pago) REFERENCES metodo_pago (id_metodo_pago),
    CONSTRAINT ck_pago_monto CHECK (monto > 0)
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
