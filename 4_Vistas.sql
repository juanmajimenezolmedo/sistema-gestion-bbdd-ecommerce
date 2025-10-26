/*
PASO 4: VISTAS
    Finalmente, permitiremos el acceso a consultar relevantes a la temática del proyecto
*/

-- 1) ProductosMasVendidos: Refleja el top-selling de la cartera de productos.

CREATE VIEW ProductosMasVendidos AS
SELECT P.ID_Producto, P.Nombre, SUM(D.Cantidad) AS Total_Vendido
FROM Productos P
JOIN Detalles_Pedido D ON P.ID_Producto = D.ID_Producto
GROUP BY P.ID_Producto
ORDER BY Total_Vendido DESC;

-- 2) ClientesPreferenciales: Muestra la lista de clientes ordenados en función del total de gasto efectuado en la web.

CREATE VIEW ClientesPreferenciales AS
SELECT C.ID_Cliente, C.Nombre, SUM(P.Total) AS Total_Comprado
FROM Clientes C
JOIN Pedidos P ON C.ID_Cliente = P.ID_Cliente
GROUP BY C.ID_Cliente
ORDER BY Total_Comprado DESC;

-- 3) EstadisticasVentas: Muestra datos relacionados con el número de pedidos, el ingreso monetario total y la media de pedidos efectuados.

CREATE VIEW EstadisticasVentas AS
SELECT COUNT(*) AS Total_Pedidos,
       SUM(Total) AS Total_Ingresos,
       AVG(Total) AS Promedio_Pedido
FROM Pedidos;

-- 4) StockCritico: Refleja solo aquellos productos con una cuantía de stock inferior a 3.

CREATE VIEW StockCritico AS
SELECT ID_Producto, Nombre, Stock
FROM Productos
WHERE Stock < 3;
