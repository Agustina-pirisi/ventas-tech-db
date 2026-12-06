USE Ventas_Tech_DB;
GO

-- === SECCIÓN 1: DROP ===
-- Eliminación de tablas en orden inverso para mantener la repetibilidad

DROP TABLE IF EXISTS ventas;      -- Depende de clientes y productos
DROP TABLE IF EXISTS productos;   -- Depende de categorías
DROP TABLE IF EXISTS clientes;    -- Es independiente
DROP TABLE IF EXISTS categorias;  -- Es independiente
GO

-- === SECCIÓN 2: CREATE ===
-- Creación del modelo relacional en 3NF con tipos DECIMAL(10,2)

CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NULL
);
GO

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    fecha_registro DATE NOT NULL
);
GO
ALTER TABLE clientes ADD region VARCHAR(100) NULL;

CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,  -- ¡Ojo acá! Usamos DECIMAL y nunca FLOAT para evitar errores de centavos
    stock INT NOT NULL,
    activo INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);
GO

CREATE TABLE ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);
GO

-- === SECCIÓN 3: INSERT ===
-- Inserción de datos respetando dependencias relacionales

INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
  (1, 'Computación',    'Laptops, PCs y monitores'),
  (2, 'Accesorios',     'Periféricos y complementos'),
  (3, 'Audio',          'Auriculares y parlantes'),
  (4, 'Almacenamiento', 'Discos y memorias');

  INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');
 
UPDATE clientes SET region = 'Norte' WHERE id_cliente = 5;
UPDATE clientes SET region = 'Sur' WHERE id_cliente = 4;
UPDATE clientes SET region = 'Centro' WHERE id_cliente = 3;

  INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, 'Mouse Inalámbrico',  2,    28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,   450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,   120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,   130.00, 18, 1),
  (6, 'Teclado Mecánico',   2,    95.00, 40, 1);

  INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,    28.00, '2024-03-06'),
  ( 3, 3, 3, 1,   450.00, '2024-03-07'),
  ( 4, 1, 4, 2,   120.00, '2024-03-08'),
  ( 5, 4, 5, 3,   130.00, '2024-03-10'),
  ( 6, 2, 6, 4,    95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,    28.00, '2024-03-13'),
  ( 9, 4, 4, 1,   120.00, '2024-03-14'),
  (10, 5, 3, 2,   450.00, '2024-03-15');

  -- === SECCIÓN 4: VALIDACIÓN ===
-- Consultas de control para verificar las filas esperadas

SELECT * FROM categorias;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas
