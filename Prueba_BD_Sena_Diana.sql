CREATE DATABASE tienda_mascotas
  
  
USE tienda_mascotas;

CREATE TABLE Direccion (
  direccion_id INT AUTO_INCREMENT PRIMARY KEY,
  calle VARCHAR(100) NOT NULL,
  ciudad VARCHAR(50) NOT NULL,
  departamento VARCHAR(50) NOT NULL,
  pais VARCHAR(50) NOT NULL
);

CREATE TABLE Cliente (
  cliente_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  telefono VARCHAR(20),
  direccion_id INT,
  FOREIGN KEY (direccion_id) REFERENCES Direccion(direccion_id)
);

CREATE TABLE Categoria (
  categoria_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  descripcion TEXT
);

CREATE TABLE Marca (
  marca_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  descripcion TEXT
);

CREATE TABLE Proveedor (
  proveedor_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  telefono VARCHAR(20),
  direccion VARCHAR(200)
);

CREATE TABLE Producto (
  producto_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  categoria_id INT NOT NULL,
  marca_id INT NOT NULL,
  FOREIGN KEY (categoria_id) REFERENCES Categoria(categoria_id),
  FOREIGN KEY (marca_id) REFERENCES Marca(marca_id)
);

CREATE TABLE Producto_Proveedor (
  producto_id INT NOT NULL,
  proveedor_id INT NOT NULL,
  precio_compra DECIMAL(10,2) NOT NULL,
  fecha_suministro DATE,
  PRIMARY KEY (producto_id, proveedor_id),
  FOREIGN KEY (producto_id) REFERENCES Producto(producto_id),
  FOREIGN KEY (proveedor_id) REFERENCES Proveedor(proveedor_id)
);

CREATE TABLE Pedido (
  pedido_id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  estado VARCHAR(20) NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  direccion_envio_id INT NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES Cliente(cliente_id),
  FOREIGN KEY (direccion_envio_id) REFERENCES Direccion(direccion_id)
);

CREATE TABLE Detalle_Pedido (
  detalle_id INT AUTO_INCREMENT PRIMARY KEY,
  pedido_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  descuento DECIMAL(10,2) NOT NULL DEFAULT 0,
  FOREIGN KEY (pedido_id) REFERENCES Pedido(pedido_id),
  FOREIGN KEY (producto_id) REFERENCES Producto(producto_id)
);

CREATE TABLE Inventario (
  inventario_id INT AUTO_INCREMENT PRIMARY KEY,
  producto_id INT NOT NULL UNIQUE,
  cantidad_disponible INT NOT NULL DEFAULT 0,
  ubicacion VARCHAR(50),
  fecha_actualizacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (producto_id) REFERENCES Producto(producto_id)
);


INSERT INTO Categoria (nombre, descripcion) VALUES
('Perros', 'Alimento para perros'),
('Gatos', 'Alimento para gatos');

INSERT INTO Marca (nombre, descripcion) VALUES
('NutriPet', 'Alimento balanceado'),
('HappyPaws', 'Alimento premium');

INSERT INTO Producto (nombre, descripcion, precio, stock, categoria_id, marca_id) VALUES
('Concentrado Adulto Razas Medianas 10kg', 'Alimento seco para perros adultos', 89900.00, 40, 1, 1),
('Concentrado Cachorro 8kg', 'Alimento seco para cachorros', 79900.00, 30, 1, 2),
('Concentrado Gato Adulto 4kg', 'Alimento seco para gatos adultos', 54900.00, 50, 2, 1),
('Comida Húmeda Gato Atún 85g', 'Lata de alimento húmedo sabor atún', 4500.00, 120, 2, 2),
('Snack Dental Perro 200g', 'Premios para limpieza dental', 18900.00, 75, 1, 2);
SELECT COUNT(*) AS total_productos
FROM Producto;

SELECT nombre, precio, stock
FROM Producto
ORDER BY producto_id;