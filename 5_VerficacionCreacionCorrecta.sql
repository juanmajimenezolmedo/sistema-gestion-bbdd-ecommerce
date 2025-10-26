USE ergosit;

-- Ver tablas
SHOW TABLES;

-- Ver estructura de una tabla
DESCRIBE clientes;

-- Ver procedimientos almacenados
SHOW PROCEDURE STATUS WHERE Db = 'ergosit';

-- Ver triggers
SHOW TRIGGERS FROM ergosit;

-- Ver vistas
SHOW FULL TABLES IN ergosit WHERE TABLE_TYPE LIKE 'VIEW';