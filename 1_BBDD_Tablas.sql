/*
PASO 1: CREACIÓN DE BASE DE DATOS Y TABLAS
    En primera instancia, es necesario sentar las bases del proyecto creando los datos y tablas pertinentes a este:
*/


-- Creamos la base de datos:

CREATE DATABASE IF NOT EXISTS ergosit;
USE ergosit;

-- Creamos las tablas:

-- 1) Categorías: Alberga el género del producto.
CREATE TABLE Categorias (
    ID_Categoria INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Descripcion TEXT
);

----------------------------------------------------

-- 2) Productos: Recoge toda la cartera de productos.
CREATE TABLE Productos (
    ID_Producto INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Descripcion TEXT,
    Precio DECIMAL(10,2),
    ID_Categoria INT,
    Stock INT,
    FOREIGN KEY (ID_Categoria) REFERENCES Categorias(ID_Categoria)
);

----------------------------------------------------

-- 3) Clientes: Almacena datos personales de los compradores.
CREATE TABLE Clientes (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Email VARCHAR(100),
    Telefono VARCHAR(15),
    Direccion VARCHAR(200)
);

----------------------------------------------------

-- 4) Pedidos: Guarda cada pedido llevado a cabo por cada cliente de forma individualizada.
CREATE TABLE Pedidos (
    ID_Pedido INT AUTO_INCREMENT PRIMARY KEY,
    ID_Cliente INT,
    Fecha_Pedido DATE,
    Estado VARCHAR(50),
    Total DECIMAL(10,2),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

----------------------------------------------------

-- 5) Detalles_Pedido: Tabla intermedia que indica cuáles son los productos que componen cada pedido.
CREATE TABLE Detalles_Pedido (
    ID_Detalle INT AUTO_INCREMENT PRIMARY KEY,
    ID_Pedido INT,
    ID_Producto INT,
    Cantidad INT,
    Precio_Unitario DECIMAL(10,2),
    FOREIGN KEY (ID_Pedido) REFERENCES Pedidos(ID_Pedido),
    FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

