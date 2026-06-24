-- Crear la base de datos
CREATE DATABASE db_datos;


-- Eliminar tablas en orden inverso a su creación (primero las que tienen dependencias)
DROP TABLE IF EXISTS notificaciones CASCADE;
DROP TABLE IF EXISTS detalle_pedidos CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS estados_pedidos CASCADE;
DROP TABLE IF EXISTS metodos_pago CASCADE;

-- Tabla de clientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    tipo_documento VARCHAR(20) NOT NULL,
    documento VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(10,2) NOT NULL CHECK (precio >= 0),
    stock INTEGER NOT NULL CHECK (stock >= 0)
);

-- Tabla de estados de pedidos
CREATE TABLE estados_pedidos (
    id_estado SERIAL PRIMARY KEY,
    nombre_estado VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla: Métodos de pago
CREATE TABLE metodos_pago (
    id_metodo_pago SERIAL PRIMARY KEY,
    nombre_metodo VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN DEFAULT TRUE
);

-- Tabla de pedidos
CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id_cliente) ON DELETE CASCADE,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    id_estado INTEGER NOT NULL REFERENCES estados_pedidos(id_estado),
    id_metodo_pago INTEGER REFERENCES metodos_pago(id_metodo_pago),
    fechaprocesado timestamp default CURRENT_TIMESTAMP
);

-- Tabla detalle de pedidos
CREATE TABLE detalle_pedidos (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    id_producto INTEGER NOT NULL REFERENCES productos(id_producto),
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10,2) NOT NULL CHECK (precio_unitario >= 0)
);

-- Tabla notificaciones (corregida)
CREATE TABLE notificaciones (
    id_notificacion SERIAL PRIMARY KEY,
    cliente_id INTEGER NOT NULL,
    pedidos_id INTEGER NOT NULL,
    notificacion VARCHAR DEFAULT 'N' NOT NULL
);

COMMENT ON TABLE notificaciones IS 'SE registra si le envio mail notificando al cliente el estado del pedido';

-- ============================================
-- INSERTS DE EJEMPLO
-- ============================================

-- Estados de pedidos
INSERT INTO estados_pedidos (nombre_estado) VALUES
('pendiente'),
('procesando'),
('enviado'),
('entregado'),
('cancelado');

-- Métodos de pago
INSERT INTO metodos_pago (nombre_metodo, descripcion, activo) VALUES
('Efectivo', 'Pago en efectivo contra entrega', true),
('Transferencia Bancaria', 'Transferencia desde cuenta bancaria', true),
('Tarjeta de Credito', 'Visa, Mastercard, American Express', true),
('Tarjeta de Debito', 'Debito bancario', true),
('Mercado Pago', 'Pago via Mercado Pago', true),
('QR Code', 'Pago con codigo QR', false);

-- Clientes
INSERT INTO clientes (tipo_documento, documento, nombre, email, telefono, direccion) VALUES
('DNI', '30111222', 'Juan Perez', 'juan.perez@example.com', '111-222-333', 'Av. Siempre Viva 123'),
('DNI', '28999111', 'Maria Gomez', 'maria.gomez@example.com', '444-555-666', 'Calle Falsa 456'),
('Pasaporte', 'XK123456', 'Carlos Lopez', 'carlos.lopez@example.com', '777-888-999', 'Boulevard Central 789'),
('DNI', '42345789', 'Ana Rodriguez', 'ana.rodriguez@example.com', '112-334-556', 'Av. Libertador 2000'),
('DNI', '36789123', 'Pedro Fernandez', 'pedro.fernandez@example.com', '998-776-554', 'Calle San Martin 321'),
('DNI', '51234678', 'Laura Martinez', 'laura.martinez@example.com', '665-443-221', 'Rivadavia 987');

-- Productos
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Laptop Lenovo', 'Laptop de 15 pulgadas con 16GB RAM', 1200.00, 10),
('Mouse Logitech', 'Mouse inalambrico ergonomico', 25.50, 50),
('Teclado Mecanico', 'Teclado mecanico retroiluminado', 75.00, 30),
('Monitor LG 24"', 'Monitor LED Full HD 24 pulgadas', 180.00, 15),
('Auriculares Sony', 'Auriculares con cancelacion de ruido', 95.00, 20),
('SSD 1TB', 'Disco solido 1TB NVMe', 110.00, 8);

-- ============================================
-- PEDIDOS CON DIFERENTES ESTADOS
-- ============================================

-- Pedido 1: pendiente - Efectivo
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(1, '2026-05-14 10:00:00', 1, 1, '2026-05-14 10:00:00');

-- Pedido 2: procesando - Tarjeta de Credito
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(2, '2026-05-14 11:00:00', 2, 3, '2026-05-14 11:30:00');

-- Pedido 3: procesando - Transferencia Bancaria
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(3, '2026-05-13 09:30:00', 2, 2, '2026-05-13 10:00:00');

-- Pedido 4: enviado - Mercado Pago
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(4, '2026-05-13 14:15:00', 3, 5, '2026-05-13 15:00:00');

-- Pedido 5: enviado - Tarjeta de Debito
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(1, '2026-05-12 08:45:00', 3, 4, '2026-05-12 10:00:00');

-- Pedido 6: entregado - Efectivo
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(5, '2026-05-11 16:20:00', 4, 1, '2026-05-12 09:00:00');

-- Pedido 7: entregado - Tarjeta de Credito
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(6, '2026-05-10 12:00:00', 4, 3, '2026-05-11 14:00:00');

-- Pedido 8: cancelado - Tarjeta de Credito
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(2, '2026-05-09 18:30:00', 5, 3, '2026-05-09 19:00:00');

-- Pedido 9: cancelado - Transferencia Bancaria
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(3, '2026-05-08 11:00:00', 5, 2, '2026-05-08 11:30:00');

-- Pedido 10: pendiente - Mercado Pago
INSERT INTO pedidos (id_cliente, fecha, id_estado, id_metodo_pago, fechaprocesado) VALUES
(4, '2026-05-14 09:00:00', 1, 5, '2026-05-14 09:00:00');

-- ============================================
-- DETALLE DE PEDIDOS
-- ============================================

-- Pedido 1 (pendiente - Efectivo) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 1200.00),
(1, 2, 2, 25.50);

-- Pedido 2 (procesando - Tarjeta Credito) - 1 producto
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(2, 3, 1, 75.00);

-- Pedido 3 (procesando - Transferencia) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(3, 4, 2, 180.00),
(3, 5, 1, 95.00);

-- Pedido 4 (enviado - Mercado Pago) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(4, 6, 1, 110.00),
(4, 2, 3, 25.50);

-- Pedido 5 (enviado - Tarjeta Debito) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(5, 1, 1, 1200.00),
(5, 5, 2, 95.00);

-- Pedido 6 (entregado - Efectivo) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(6, 3, 2, 75.00),
(6, 4, 1, 180.00);

-- Pedido 7 (entregado - Tarjeta Credito) - 2 productos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(7, 6, 2, 110.00),
(7, 2, 5, 25.50);

-- Pedido 8 (cancelado - Tarjeta Credito) - 1 producto
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(8, 4, 1, 180.00);

-- Pedido 9 (cancelado - Transferencia) - 1 producto
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(9, 1, 1, 1200.00);

-- Pedido 10 (pendiente - Mercado Pago) - 1 producto
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(10, 3, 1, 75.00);

-- ============================================
-- NOTIFICACIONES (algunos clientes ya notificados)
-- ============================================

INSERT INTO notificaciones (cliente_id, pedidos_id, notificacion) VALUES
(1, 1, 'S'),  -- Notificado
(2, 2, 'S'),  -- Notificado
(3, 3, 'N'),  -- No notificado
(4, 4, 'S'),  -- Notificado
(1, 5, 'N'),  -- No notificado
(5, 6, 'S'),  -- Notificado
(6, 7, 'S'),  -- Notificado
(2, 8, 'N'),  -- No notificado
(3, 9, 'N'),  -- No notificado
(4, 10, 'N'); -- No notificado

-- ============================================
-- CONSULTAS DE VERIFICACION
-- ============================================

-- Ver todos los pedidos con su estado y metodo de pago
SELECT 
    p.id_pedido,
    c.nombre AS cliente,
    e.nombre_estado AS estado,
    mp.nombre_metodo AS metodo_pago,
    TO_CHAR(p.fecha, 'DD-MM-YYYY HH24:MI') AS fecha_pedido
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
JOIN estados_pedidos e ON p.id_estado = e.id_estado
LEFT JOIN metodos_pago mp ON p.id_metodo_pago = mp.id_metodo_pago
ORDER BY p.fecha DESC;

-- Contar pedidos por estado
SELECT 
    e.nombre_estado,
    COUNT(p.id_pedido) AS cantidad
FROM estados_pedidos e
LEFT JOIN pedidos p ON e.id_estado = p.id_estado
GROUP BY e.id_estado
ORDER BY e.id_estado;

-- Notificaciones pendientes
SELECT 
    n.id_notificacion,
    c.nombre AS cliente,
    p.id_pedido,
    e.nombre_estado
FROM notificaciones n
JOIN clientes c ON n.cliente_id = c.id_cliente
JOIN pedidos p ON n.pedidos_id = p.id_pedido
JOIN estados_pedidos e ON p.id_estado = e.id_estado
WHERE n.notificacion = 'N';