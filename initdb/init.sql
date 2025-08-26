
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    email VARCHAR(100),
    edad INT
);

INSERT INTO usuarios (nombre, email, edad) VALUES
('José Hurtado', 'jose@example.com', 35),
('Massiel', 'massiel@example.com', 33),
('Aitana', 'aitana@example.com', 9),
('Ariana', 'ariana@example.com', 4),
('Ainara', 'ainara@example.com', 2);
