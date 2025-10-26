/*
PASO 2: PROCEDIMIENTOS ALMACENADOS
    Tras haber definido las bases del ejercicio a través de la base de datos y las tablas, es necesaria la creación de las funciones destinadas al cumplimiento de ciertos procesos:
*/


-- 1) RegistrarCliente: Procedimiento con el que poder registrar la información de los clientes (nombre, email, teléfono y dirección).

-- Abrimos el delimitador con el que poder usar BEGIN y END posteriormente:
DELIMITER $$

-- Creamos el procedimiento:
CREATE PROCEDURE RegistrarCliente ( 
    
    -- Agregamos "p_" para simbolizar "parámetros" externos que entran al procedimiento:
    IN p_nombre VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_telefono VARCHAR(15),
    IN p_direccion VARCHAR(200)
)

-- Iniciamos el procedimiento de inserción en tabla con BEGIN...
BEGIN 
    INSERT INTO Clientes (Nombre, Email, Telefono, Direccion)
    VALUES (p_nombre, p_email, p_telefono, p_direccion);

-- ...Y cerramos con END $$:
END $$

-- Cerramos delimitador:
DELIMITER ;

--------------------------------------------------------------------------------------------------------


-- 2) CrearPedido: Procedimiento que confecciona un pedido usando los ID's del cliente consumidor y de los productos contenidos, así como su cantidad.

-- Aplicamos delimitador
DELIMITER $$

-- Creamos el procedimiento:
CREATE PROCEDURE CrearPedido (
    IN p_id_cliente INT,
    IN p_id_producto INT,
    IN p_cantidad INT
)

-- Iniciamos el procedimiento con BEGIN:
BEGIN
    
    -- Declaramos tanto el precio del producto como el ID del nuevo pedido.
    -- Además, irán precedidas de "v_" para indicar que son "variables" dentro del procedimiento:
    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_id_pedido INT;
    
    -- Creamos el pedido marcándolo por defecto con un estado "Pendiente" y con un total de 0:
    INSERT INTO Pedidos (ID_Cliente, Fecha_Pedido, Estado, Total)
    VALUES (p_id_cliente, CURDATE(), 'Pendiente', 0);

    -- Obtenemos el ID del nuevo pedido equiparándolo al último ID introducido:
    SET v_id_pedido = LAST_INSERT_ID();

    -- Sacamos el precio del producto en cuestión:
    SELECT Precio INTO v_precio FROM Productos WHERE ID_Producto = p_id_producto;

    -- Insertamos todos los detalles previos en Detalles_Pedido:
    INSERT INTO Detalles_Pedido (ID_Pedido, ID_Producto, Cantidad, Precio_Unitario)
    VALUES (v_id_pedido, p_id_producto, p_cantidad, v_precio);

    -- Actualizamos el stock para, posteriormente, efectuar el cálculo total:
    CALL ActualizarStock(p_id_producto, p_cantidad);
    CALL CalcularTotalPedido(v_id_pedido, @p_total);
    UPDATE Pedidos SET Total = @p_total WHERE ID_Pedido = v_id_pedido;

-- Cerramos procedimiento con END:
END $$

-- Cerramos delimitador:
DELIMITER ;

--------------------------------------------------------------------------------------------------------


-- 3) Actualizar stock: Cambia el valor del stock de un producto mediante la resta de "p_cantidad" sobre este.

-- Aplicamos delimitador:
DELIMITER $$

-- Creamos procedimiento:
CREATE PROCEDURE ActualizarStock (
    IN p_id_producto INT,
    IN p_cantidad INT
)

-- Iniciamos procedimiento con BEGIN...
BEGIN
    UPDATE Productos SET Stock = Stock - p_cantidad
    WHERE ID_Producto = p_id_producto;

-- ... Y cerramos con END:
END $$

-- Cerramos procedimiento:
DELIMITER ;

--------------------------------------------------------------------------------------------------------


-- 4) CalcularTotalPedido: Halla la cifra total del coste del pedido recurriendo a recursos como la multiplicación de la cantidad de un producto por su precio de venta unitario.

-- Aplicamos delimitador:
DELIMITER $$

-- Creamos procedimiento:
CREATE PROCEDURE CalcularTotalPedido (
    IN p_id_pedido INT,
    OUT p_total DECIMAL(10,2)
)

-- Iniciamos procedimiento con BEGIN...
BEGIN
    SELECT SUM(Cantidad * Precio_Unitario)
    INTO p_total
    FROM Detalles_Pedido
    WHERE ID_Pedido = p_id_pedido;

-- ...Y cerramos con END:
END $$

-- Cerramos procedimiento:
DELIMITER ;

--------------------------------------------------------------------------------------------------------


-- 5) GenerarReporteVentas: La función de este procedimiento pasa por mostrar el número de pedidos efectuados entre "fecha_inicio" y "fecha_fin"

-- Aplicamos delimitador:
DELIMITER $$

-- Creamos procedimiento:
CREATE PROCEDURE GenerarReporteVentas (
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE
)

-- Iniciamos procedimiento con BEGIN...
BEGIN
    SELECT P.ID_Pedido, P.Fecha_Pedido, C.Nombre, P.Total
    FROM Pedidos P
    JOIN Clientes C ON P.ID_Cliente = C.ID_Cliente
    WHERE P.Fecha_Pedido BETWEEN p_fecha_inicio AND p_fecha_fin;

-- ...Y cerramos con END:
END $$

-- Cerramos procedimiento:
DELIMITER ;
