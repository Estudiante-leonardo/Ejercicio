-- ============================================
-- Base de Datos: Tienda Online
-- Sistema de Gestión de Tienda E-commerce
-- ============================================

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS tienda_db;
USE tienda_db;

-- ============================================
-- Tabla: Usuarios
-- ============================================
CREATE TABLE IF NOT EXISTS usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    ciudad VARCHAR(100),
    codigo_postal VARCHAR(20),
    pais VARCHAR(100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    rol VARCHAR(50) DEFAULT 'USER',
    CONSTRAINT chk_rol CHECK (rol IN ('USER', 'ADMIN', 'MODERATOR')),
    INDEX idx_email (email),
    INDEX idx_activo (activo),
    INDEX idx_rol (rol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Categorías
-- ============================================
CREATE TABLE IF NOT EXISTS categorias (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) UNIQUE NOT NULL,
    descripcion TEXT,
    icono VARCHAR(255),
    imagen_url VARCHAR(500),
    activa BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_nombre_categoria CHECK (nombre != ''),
    INDEX idx_nombre_categoria (nombre),
    INDEX idx_activa (activa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Productos
-- ============================================
CREATE TABLE IF NOT EXISTS productos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    stock_minimo INT DEFAULT 5,
    categoria_id BIGINT NOT NULL,
    imagen_url VARCHAR(500),
    imagen_urls_adicionales JSON,
    sku VARCHAR(100) UNIQUE,
    peso DECIMAL(10,2),
    dimensiones VARCHAR(100),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    destacado BOOLEAN DEFAULT FALSE,
    rating DECIMAL(3,2) DEFAULT 0,
    numero_resenas INT DEFAULT 0,
    CONSTRAINT chk_precio_producto CHECK (precio >= 0),
    CONSTRAINT chk_stock_producto CHECK (stock >= 0),
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE RESTRICT,
    INDEX idx_nombre_producto (nombre),
    INDEX idx_categoria_id (categoria_id),
    INDEX idx_activo_producto (activo),
    INDEX idx_destacado (destacado),
    INDEX idx_sku (sku)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Reseñas de Productos
-- ============================================
CREATE TABLE IF NOT EXISTS resenas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    producto_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    calificacion INT NOT NULL,
    titulo VARCHAR(200),
    comentario TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    activa BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_calificacion CHECK (calificacion BETWEEN 1 AND 5),
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    INDEX idx_producto_id (producto_id),
    INDEX idx_usuario_id (usuario_id),
    INDEX idx_calificacion (calificacion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Carrito Temporal
-- ============================================
CREATE TABLE IF NOT EXISTS carrito (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT NOT NULL,
    producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_cantidad_carrito CHECK (cantidad > 0),
    CONSTRAINT uk_usuario_producto UNIQUE (usuario_id, producto_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE,
    INDEX idx_usuario_carrito (usuario_id),
    INDEX idx_producto_carrito (producto_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Pedidos
-- ============================================
CREATE TABLE IF NOT EXISTS pedidos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT NOT NULL,
    numero_pedido VARCHAR(50) UNIQUE NOT NULL,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_entrega TIMESTAMP NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    impuestos DECIMAL(10,2) NOT NULL DEFAULT 0,
    envio DECIMAL(10,2) NOT NULL DEFAULT 0,
    total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    metodo_pago VARCHAR(100),
    numero_transaccion VARCHAR(100),
    direccion_entrega TEXT NOT NULL,
    ciudad_entrega VARCHAR(100),
    codigo_postal_entrega VARCHAR(20),
    pais_entrega VARCHAR(100),
    notas TEXT,
    CONSTRAINT chk_estado CHECK (estado IN ('PENDIENTE', 'CONFIRMADO', 'PREPARANDO', 'ENVIADO', 'ENTREGADO', 'CANCELADO', 'DEVUELTO')),
    CONSTRAINT chk_totales CHECK (subtotal >= 0 AND impuestos >= 0 AND envio >= 0 AND total >= 0),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE RESTRICT,
    INDEX idx_usuario_pedido (usuario_id),
    INDEX idx_estado_pedido (estado),
    INDEX idx_fecha_pedido (fecha_pedido),
    INDEX idx_numero_pedido (numero_pedido)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Detalles del Pedido
-- ============================================
CREATE TABLE IF NOT EXISTS detalles_pedido (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    pedido_id BIGINT NOT NULL,
    producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    descuento DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT chk_cantidad_detalle CHECK (cantidad > 0),
    CONSTRAINT chk_precios_detalle CHECK (precio_unitario >= 0 AND subtotal >= 0 AND descuento >= 0),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE RESTRICT,
    INDEX idx_pedido_detalle (pedido_id),
    INDEX idx_producto_detalle (producto_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Métodos de Pago
-- ============================================
CREATE TABLE IF NOT EXISTS metodos_pago (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    numero_tarjeta_encriptado VARCHAR(255),
    nombre_titular VARCHAR(100),
    fecha_expiracion VARCHAR(7),
    es_predeterminado BOOLEAN DEFAULT FALSE,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_tipo_pago CHECK (tipo IN ('TARJETA_CREDITO', 'TARJETA_DEBITO', 'PAYPAL', 'TRANSFERENCIA')),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    INDEX idx_usuario_metodo (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Historial de Cambios de Pedidos
-- ============================================
CREATE TABLE IF NOT EXISTS historial_pedidos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    pedido_id BIGINT NOT NULL,
    estado_anterior VARCHAR(50),
    estado_nuevo VARCHAR(50),
    fecha_cambio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario_admin_id BIGINT,
    comentario TEXT,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_admin_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_pedido_historial (pedido_id),
    INDEX idx_fecha_cambio (fecha_cambio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Devoluciones
-- ============================================
CREATE TABLE IF NOT EXISTS devoluciones (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    pedido_id BIGINT NOT NULL,
    detalle_pedido_id BIGINT NOT NULL,
    cantidad_devuelta INT NOT NULL,
    motivo VARCHAR(255),
    descripcion TEXT,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    fecha_solicitud TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_procesada TIMESTAMP NULL,
    monto_reembolso DECIMAL(10,2),
    CONSTRAINT chk_cantidad_devolucion CHECK (cantidad_devuelta > 0),
    CONSTRAINT chk_estado_devolucion CHECK (estado IN ('PENDIENTE', 'APROBADA', 'RECHAZADA', 'PROCESADA')),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (detalle_pedido_id) REFERENCES detalles_pedido(id) ON DELETE CASCADE,
    INDEX idx_pedido_devolucion (pedido_id),
    INDEX idx_estado_devolucion (estado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Cupones/Descuentos
-- ============================================
CREATE TABLE IF NOT EXISTS cupones (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    descripcion TEXT,
    tipo_descuento VARCHAR(50),
    valor_descuento DECIMAL(10,2),
    porcentaje_descuento DECIMAL(5,2),
    minimo_compra DECIMAL(10,2),
    maximo_usos INT,
    usos_realizados INT DEFAULT 0,
    fecha_inicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_expiracion TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_tipo_descuento CHECK (tipo_descuento IN ('FIJO', 'PORCENTAJE')),
    CONSTRAINT chk_valor_cupon CHECK ((tipo_descuento = 'FIJO' AND valor_descuento >= 0) OR (tipo_descuento = 'PORCENTAJE' AND porcentaje_descuento >= 0 AND porcentaje_descuento <= 100)),
    INDEX idx_codigo_cupon (codigo),
    INDEX idx_activo_cupon (activo),
    INDEX idx_fecha_expiracion (fecha_expiracion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Uso de Cupones
-- ============================================
CREATE TABLE IF NOT EXISTS uso_cupones (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cupon_id BIGINT NOT NULL,
    pedido_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    descuento_aplicado DECIMAL(10,2),
    fecha_uso TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cupon_id) REFERENCES cupones(id) ON DELETE RESTRICT,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    INDEX idx_cupon_uso (cupon_id),
    INDEX idx_pedido_uso (pedido_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: Auditoría
-- ============================================
CREATE TABLE IF NOT EXISTS auditoria (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    tabla_afectada VARCHAR(100),
    tipo_operacion VARCHAR(50),
    id_registro BIGINT,
    usuario_id BIGINT,
    datos_anteriores JSON,
    datos_nuevos JSON,
    fecha_operacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    CONSTRAINT chk_operacion CHECK (tipo_operacion IN ('INSERT', 'UPDATE', 'DELETE')),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_tabla_afectada (tabla_afectada),
    INDEX idx_fecha_operacion (fecha_operacion),
    INDEX idx_tipo_operacion (tipo_operacion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- DATOS INICIALES
-- ============================================

-- Insertar Categorías
INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Electrónica', 'Productos electrónicos y gadgets', TRUE),
('Ropa y Accesorios', 'Prendas de vestir y accesorios', TRUE),
('Libros', 'Libros impresos y digitales', TRUE),
('Hogar y Jardín', 'Artículos para el hogar y jardín', TRUE),
('Deportes', 'Equipos y artículos deportivos', TRUE),
('Salud y Belleza', 'Productos de salud y cuidado personal', TRUE);

-- Insertar Usuario Admin
INSERT INTO usuarios (nombre, email, password, telefono, rol, activo) VALUES
('Administrador', 'admin@tienda.com', '$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lm', '1234567890', 'ADMIN', TRUE);

-- Insertar Productos de Ejemplo
INSERT INTO productos (nombre, descripcion, precio, stock, categoria_id, activo, destacado) VALUES
('Laptop Dell XPS 13', 'Laptop ultradelgada de 13 pulgadas con Intel i7', 1299.99, 10, 1, TRUE, TRUE),
('Mouse Inalámbrico', 'Mouse inalámbrico con batería de larga duración', 29.99, 50, 1, TRUE, FALSE),
('Teclado Mecánico RGB', 'Teclado mecánico con retroiluminación RGB', 149.99, 25, 1, TRUE, FALSE),
('Camiseta de Algodón', 'Camiseta 100% algodón, varios colores disponibles', 19.99, 100, 2, TRUE, FALSE),
('Pantalones Jeans', 'Pantalones jeans clásicos ajuste regular', 49.99, 75, 2, TRUE, FALSE),
('El Quijote - Edición Clásica', 'Novela clásica de Miguel de Cervantes', 15.99, 30, 3, TRUE, TRUE),
('Lámpara LED de Escritorio', 'Lámpara LED ajustable para escritorio', 39.99, 40, 4, TRUE, FALSE),
('Mancuernas Ajustables', 'Set de mancuernas de 2-20 kg ajustables', 199.99, 15, 5, TRUE, FALSE),
('Crema Facial Hidratante', 'Crema hidratante para todo tipo de piel', 24.99, 60, 6, TRUE, FALSE),
('Protector Solar SPF 50', 'Protector solar de amplio espectro', 22.99, 80, 6, TRUE, FALSE);

-- ============================================
-- ÍNDICES ADICIONALES PARA OPTIMIZACIÓN
-- ============================================
CREATE INDEX idx_productos_destacados ON productos (activo, destacado, precio);
CREATE INDEX idx_pedidos_usuario_estado ON pedidos (usuario_id, estado);
CREATE INDEX idx_detalles_pedido_totales ON detalles_pedido (pedido_id, cantidad, precio_unitario);

-- ============================================
-- VISTAS ÚTILES
-- ============================================

-- Vista: Resumen de Ventas Diarias
CREATE OR REPLACE VIEW vw_ventas_diarias AS
SELECT 
    DATE(fecha_pedido) as fecha,
    COUNT(*) as num_pedidos,
    SUM(total) as total_ventas,
    AVG(total) as ticket_promedio,
    COUNT(DISTINCT usuario_id) as clientes_unicos
FROM pedidos
WHERE estado IN ('CONFIRMADO', 'PREPARANDO', 'ENVIADO', 'ENTREGADO')
GROUP BY DATE(fecha_pedido)
ORDER BY fecha DESC;

-- Vista: Productos Más Vendidos
CREATE OR REPLACE VIEW vw_productos_mas_vendidos AS
SELECT 
    p.id,
    p.nombre,
    p.precio,
    COUNT(dp.id) as cantidad_vendida,
    SUM(dp.cantidad) as unidades_vendidas,
    SUM(dp.subtotal) as ingresos_totales,
    AVG(r.calificacion) as calificacion_promedio
FROM productos p
LEFT JOIN detalles_pedido dp ON p.id = dp.producto_id
LEFT JOIN pedidos ped ON dp.pedido_id = ped.id
LEFT JOIN resenas r ON p.id = r.producto_id AND r.activa = TRUE
WHERE ped.estado IN ('CONFIRMADO', 'PREPARANDO', 'ENVIADO', 'ENTREGADO') OR ped.id IS NULL
GROUP BY p.id, p.nombre, p.precio
ORDER BY unidades_vendidas DESC;

-- Vista: Clientes Más Activos
CREATE OR REPLACE VIEW vw_clientes_activos AS
SELECT 
    u.id,
    u.nombre,
    u.email,
    COUNT(p.id) as total_pedidos,
    SUM(p.total) as gasto_total,
    MAX(p.fecha_pedido) as ultima_compra,
    AVG(p.total) as gasto_promedio
FROM usuarios u
LEFT JOIN pedidos p ON u.id = p.usuario_id
WHERE u.activo = TRUE
GROUP BY u.id, u.nombre, u.email
ORDER BY gasto_total DESC;

-- ============================================
-- Script Completado
-- ============================================
-- Fecha de creación: 2026-05-07
-- Versión: 1.0
-- Descripción: Script completo para la creación de la base de datos
--              de la tienda online con todas las tablas, índices y datos iniciales
