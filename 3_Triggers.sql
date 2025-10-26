/*
PASO 3: TRIGGERS
    Habiendo concluido los Procesos Almacenados, pasamos a la creación de los disparadores ejecutables en respuesta a los eventos del PASO 2:
*/


-- 1) ControlStock: Comprueba si hay un stock suficiente de producto antes que se inserte en "Detalles_Pedido".

DELIMITER $$
CREATE TRIGGER ControlStock
BEFORE INSERT ON Detalles_Pedido
FOR EACH ROW
BEGIN
    DECLARE stock_actual INT;
    SELECT Stock INTO stock_actual FROM Productos WHERE ID_Producto = NEW.ID_Producto;

    -- Si el stock actual fuese menos a la cantidad demandada... 
    IF stock_actual < NEW.Cantidad THEN

        -- ...Detenemos la ejecución del proceso mediante SIGNAL SQLSTATE '45000' (número válido en este contexto) y desplegamos un mensaje de error:
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '¡ERROR! No hay suficiente stock de producto';
    END IF;
END $$
DELIMITER ;

--------------------------------------------------------------------------------------------------------


-- 2) ActualizarTotalPedido: Tras insertar un producto en "Detalles_pedido", inicia un proceso con el que actualizar el total del pedido inmediatamente.

DELIMITER $$
CREATE TRIGGER ActualizarTotalPedido
AFTER INSERT ON Detalles_Pedido
FOR EACH ROW
BEGIN
    DECLARE total DECIMAL(10,2);
    CALL CalcularTotalPedido(NEW.ID_Pedido, total);
    UPDATE Pedidos SET Total = total WHERE ID_Pedido = NEW.ID_Pedido;
END $$
DELIMITER ;

-- 3) RegistroHistorico: Se encarga crear un historial de cambios en el precio de un determinado producto.

-- Primeramente tendremos que crear la tabla 'Historico_Precios' en la que adjuntar información relevante al proceso de cambio:
CREATE TABLE Historico_Precios (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    ID_Producto INT,
    Precio_Anterior DECIMAL(10,2),
    Precio_Nuevo DECIMAL(10,2),
    Fecha_Cambio DATETIME
);

-- Seguidamente, establecemos el trigger "RegistroHistorico"
DELIMITER $$
CREATE TRIGGER RegistroHistorico
BEFORE UPDATE ON Productos
FOR EACH ROW
BEGIN

    -- En caso de que los precios antiguo y nuevo fuesen distintos...
    IF OLD.Precio <> NEW.Precio THEN
       
        -- ... Insertamos en cada campo de la tabla los valores correspondientes:
        INSERT INTO Historico_Precios (ID_Producto, Precio_Anterior, Precio_Nuevo, Fecha_Cambio)
        VALUES (OLD.ID_Producto, OLD.Precio, NEW.Precio, NOW());
    END IF;
END $$
DELIMITER ;


-- 4) NotificacionStockBajo: En caso de que el stock de un producto fuese inferior a 3 unidades, 

-- Al igual que antes, tendremos que crear premeditadamente una tabla auxiliar al trigger, denominada "Alerta_Stock":
CREATE TABLE Alerta_Stock (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    ID_Producto INT,
    Stock_Actual INT,
    Fecha_Alerta DATETIME
);

DELIMITER $$
CREATE TRIGGER NotificacionStockBajo
AFTER UPDATE ON Productos
FOR EACH ROW
BEGIN

    -- Como se mencionó más arriba, si "NEW.Stock" fuese inferior a 3...
    IF NEW.Stock < 3 THEN

        -- Insertaremos en la tabla "Alerta_Stock" los datos relativos tanto al producto como a su stock en ese momento:
        INSERT INTO Alerta_Stock (ID_Producto, Stock_Actual, Fecha_Alerta)
        VALUES (NEW.ID_Producto, NEW.Stock, NOW());
    END IF;
END $$
DELIMITER ;



