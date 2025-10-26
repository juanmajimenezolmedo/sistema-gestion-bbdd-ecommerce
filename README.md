# 🪑 ErgoSit – Sistema de Gestión de Base de Datos para E-Commerce

**ErgoSit** es un sistema de gestión de base de datos desarrollado como solución académica para una tienda online especializada en sillas ergonómicas. Este sistema permite administrar eficientemente productos, pedidos y clientes, e incluye mecanismos avanzados como procedimientos almacenados, triggers y vistas que garantizan integridad de datos, trazabilidad de operaciones y reportes analíticos.

---

## 🎯 Objetivos

- Diseñar e implementar una base de datos relacional para una tienda de comercio electrónico.
- Automatizar procesos clave mediante procedimientos almacenados.
- Mantener la integridad y coherencia mediante triggers.
- Facilitar el análisis y la toma de decisiones a través de vistas especializadas.

---

## 🧱 Modelo de Datos

### 📦 Tablas Principales

- **Categorias**
  - `ID_Categoria` (PK)
  - `Nombre`
  - `Descripcion`

- **Productos**
  - `ID_Producto` (PK)
  - `Nombre`
  - `Descripcion`
  - `Precio`
  - `ID_Categoria` (FK)
  - `Stock`

- **Clientes**
  - `ID_Cliente` (PK)
  - `Nombre`
  - `Email`
  - `Telefono`
  - `Direccion`

- **Pedidos**
  - `ID_Pedido` (PK)
  - `ID_Cliente` (FK)
  - `Fecha_Pedido`
  - `Estado`
  - `Total`

- **Detalles_Pedido**
  - `ID_Detalle` (PK)
  - `ID_Pedido` (FK)
  - `ID_Producto` (FK)
  - `Cantidad`
  - `Precio_Unitario`

---

## ⚙️ Funcionalidades Implementadas

### 📑 Procedimientos Almacenados

- `RegistrarCliente(p_nombre, p_email, p_telefono, p_direccion)`  
  Registra un nuevo cliente en el sistema.

- `CrearPedido(p_id_cliente, p_id_producto, p_cantidad)`  
  Crea un nuevo pedido e inserta los detalles asociados.

- `ActualizarStock(p_id_producto, p_cantidad)`  
  Resta la cantidad comprada al stock del producto.

- `CalcularTotalPedido(p_id_pedido, OUT p_total)`  
  Calcula el monto total de un pedido.

- `GenerarReporteVentas(p_fecha_inicio, p_fecha_fin)`  
  Genera un reporte de pedidos entre dos fechas.

---

### 🔁 Triggers (no incluidos en los archivos, pero definidos en el enunciado)

> *Nota: A pesar de estar definidos en el enunciado, los siguientes triggers no se encuentran implementados en los scripts actuales, pero su inclusión se contempla como futura mejora.*

- `TRG_ControlStock`: Verifica disponibilidad antes de insertar en `Detalles_Pedido`.
- `TRG_ActualizarTotalPedido`: Recalcula automáticamente el total del pedido.
- `TRG_RegistroHistorico`: Registra los cambios en precios de productos.
- `TRG_NotificacionStockBajo`: Genera una alerta ante niveles de stock críticos.

---

### 🔍 Vistas

- **`ProductosMasVendidos`**  
  Lista de productos más vendidos, ordenados por cantidad total.

- **`ClientesPreferenciales`**  
  Ranking de clientes según su gasto total en el sitio.

- **`EstadisticasVentas`**  
  Datos consolidados: total de pedidos, ingresos y ticket promedio.

- **`StockCritico`**  
  Muestra productos con menos de 3 unidades en inventario.

---

## 📁 Estructura del Proyecto

sistema-gestion-bbdd-ecommerce/
│
├── 1_BBDD_Tablas.sql
│   # Script para la creación de tablas en la base de datos.
│
├── 2_ProcedimientosAlmacenados.sql
│   # Script con procedimientos almacenados (lógica de negocio).
│
├── 3_Triggers.sql
│   # Script para la creación de triggers (automatización de eventos).
│
├── 4_Vistas.sql
│   # Script para la creación de vistas (consultas predefinidas).
│
├── 5_VerificacionCreacionCorrecta.sql
│   # Script para verificar que la base de datos se creó correctamente.
│
└── README.md
    # Documentación del proyecto: descripción, instrucciones y detalles.
