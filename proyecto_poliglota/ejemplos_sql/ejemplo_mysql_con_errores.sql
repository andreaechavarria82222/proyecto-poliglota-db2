-- Script MySQL de prueba (3 tablas relacionadas con PK/FK + procedimiento + errores intencionales)
-- Errores intencionales:
--   1. Falta una coma después de "titulo VARCHAR(120) NOT NULL" en la tabla libros.
--   2. La FK en prestamos referencia "libros(id_inexistente)" en lugar de "libros(id)".

CREATE TABLE autores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    autor_id INT NOT NULL,
    titulo VARCHAR(120) NOT NULL
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (autor_id) REFERENCES autores(id)
) ENGINE=InnoDB;

CREATE TABLE prestamos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    libro_id INT NOT NULL,
    lector VARCHAR(100) NOT NULL,
    estado VARCHAR(30) DEFAULT 'PRESTADO',
    FOREIGN KEY (libro_id) REFERENCES libros(id_inexistente)
) ENGINE=InnoDB;

DELIMITER //
CREATE PROCEDURE devolver_prestamo(IN p_prestamo_id INT)
BEGIN
    UPDATE prestamos SET estado = 'DEVUELTO' WHERE id = p_prestamo_id;
END //
DELIMITER ;

CALL devolver_prestamo(1);

SELECT a.nombre AS autor, l.titulo, pr.lector, pr.estado
FROM autores a
JOIN libros l ON a.id = l.autor_id
JOIN prestamos pr ON l.id = pr.libro_id;
