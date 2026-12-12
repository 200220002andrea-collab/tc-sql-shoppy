PRAGMA foreign_keys = ON;

-- Eliminar las tablas en orden inverso de dependencia
DROP TABLE IF EXISTS suministros;
DROP TABLE IF EXISTS piezas;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS categorias;

-- Tabla de categorias
CREATE TABLE categorias (
    id_categoria INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE
        CHECK (TRIM(nombre) <> '')
);

-- Tabla de proveedores
CREATE TABLE proveedores (
    id_proveedor INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL CHECK (TRIM(nombre) <> ''),
    direccion TEXT NOT NULL CHECK (TRIM(direccion) <> ''),
    ciudad TEXT NOT NULL CHECK (TRIM(ciudad) <> ''),
    provincia TEXT NOT NULL CHECK (TRIM(provincia) <> '')
);

-- Tabla de piezas
CREATE TABLE piezas (
    id_pieza INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL CHECK (TRIM(nombre) <> ''),
    color TEXT NOT NULL CHECK (TRIM(color) <> ''),
    precio NUMERIC NOT NULL CHECK (precio >= 0),
    id_categoria INTEGER NOT NULL,
    FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);

-- Tabla de suministros
CREATE TABLE suministros (
    id_suministro INTEGER PRIMARY KEY,
    id_proveedor INTEGER NOT NULL,
    id_pieza INTEGER NOT NULL,
    cantidad INTEGER NOT NULL
        CHECK (cantidad > 0),
    fecha TEXT NOT NULL
        CHECK (
            DATE(fecha, '+0 days') IS NOT NULL
            AND DATE(fecha, '+0 days') = fecha
        ),
    FOREIGN KEY (id_proveedor)
        REFERENCES proveedores(id_proveedor),
    FOREIGN KEY (id_pieza)
        REFERENCES piezas(id_pieza)
);
-- Indices para optimizar las consultas

CREATE INDEX idx_suministros_fecha
ON suministros(fecha);

CREATE INDEX idx_suministros_proveedor
ON suministros(id_proveedor);

CREATE INDEX idx_suministros_pieza
ON suministros(id_pieza);
