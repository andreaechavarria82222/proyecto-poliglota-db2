-- Script PostgreSQL de prueba (3 tablas relacionadas con PK/FK + procedimiento + errores intencionales)
-- Errores intencionales:
--   1. Falta una coma después de "estado VARCHAR(30) DEFAULT 'PENDIENTE'" en la tabla pedidos.
--   2. La FK en detalles_pedido referencia "pedidos(id_inexistente)" en lugar de "pedidos(id)".

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(80) NOT NULL
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(id),
    estado VARCHAR(30) DEFAULT 'PENDIENTE'
    total NUMERIC(10,2) NOT NULL
);

CREATE TABLE detalles_pedido (
    id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL REFERENCES pedidos(id_inexistente),
    producto VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL
);

CREATE OR REPLACE PROCEDURE aprobar_pedido(p_id INT)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE pedidos SET estado = 'APROBADO' WHERE id = p_id;
END;
$$;

CALL aprobar_pedido(1);

SELECT c.nombre AS cliente, c.ciudad, p.estado, d.producto, d.cantidad, d.precio_unitario
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
JOIN detalles_pedido d ON p.id = d.pedido_id;
