
DROP DATABASE IF EXISTS ferreteria_el_martillo;
CREATE DATABASE ferreteria_el_martillo;
USE ferreteria_el_martillo;


CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT,
    Nombre       VARCHAR(15) NOT NULL,
    Descripcion  VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_categoria),
    UNIQUE (Nombre)
);

CREATE TABLE Ubicacion_Her (
    id_ubicacion INT AUTO_INCREMENT,
    Pasillo      INT NOT NULL,
    Estante      INT NOT NULL,
    PRIMARY KEY (id_ubicacion),
    UNIQUE (Pasillo, Estante)
);

CREATE TABLE Proveedores (
    Identificacion      VARCHAR(9) NOT NULL,
    Nombre               VARCHAR(30) NOT NULL,
    Persona_contacto     VARCHAR(20) NOT NULL,
    Telefono             VARCHAR(12) NOT NULL,
    Correo_electronico   VARCHAR(50) NOT NULL,
    Dirreccion           VARCHAR(30) NULL,
    Ciudad               VARCHAR(20) NULL,
    Estado               VARCHAR(10) NOT NULL DEFAULT 'Activo',
    PRIMARY KEY (Identificacion),
    UNIQUE (Telefono),
    UNIQUE (Correo_electronico),
    CHECK (Estado IN ('Activo', 'Inactivo'))
);


CREATE TABLE Producto (
    Codigo        INT AUTO_INCREMENT,
    id_categoria  INT NOT NULL,
    id_ubicacion  INT NOT NULL,
    Nombre_com    VARCHAR(25) NOT NULL,
    Descripcion   VARCHAR(50) NOT NULL,
    Marca         VARCHAR(15) NULL,
    Unidad_venta  INT NOT NULL,
    Precio_venta  INT NOT NULL,
    Estado        VARCHAR(50) NOT NULL DEFAULT 'Disponible',
    Cant_min      INT NOT NULL,
    Cant_max      INT NOT NULL,
    Cant_disp     INT NOT NULL DEFAULT 0,
    PRIMARY KEY (Codigo),
    FOREIGN KEY (id_categoria) REFERENCES Categoria (id_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_ubicacion) REFERENCES Ubicacion_Her (id_ubicacion)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    UNIQUE (id_ubicacion),
    CHECK (Estado IN ('Disponible', 'Descontinuado')),
    CHECK (Cant_disp >= 0),
    CHECK (Cant_min <= Cant_max),
    CHECK (Precio_venta >= 0)
);

CREATE TABLE reg_proveedores (
    Codigo_producto         INT NOT NULL,
    Identificacion_proveedor VARCHAR(9) NOT NULL,
    ref_proveedor            INT NOT NULL,
    precio_compra            INT NOT NULL,
    dias_entrega             INT NOT NULL,
    Estado                   VARCHAR(10) NOT NULL DEFAULT 'Activo',
    PRIMARY KEY (Codigo_producto, Identificacion_proveedor),
    FOREIGN KEY (Codigo_producto) REFERENCES Producto (Codigo)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Identificacion_proveedor) REFERENCES Proveedores (Identificacion)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CHECK (precio_compra >= 0),
    CHECK (dias_entrega >= 0)
);