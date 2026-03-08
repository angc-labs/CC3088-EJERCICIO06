-- ANGEL GABRIEL CHAVEZ OTZOY
-- 24248
-- 06 / 02 / 2026

-- PARTE 2

-- setup 
\connect ejercicio0602;

CREATE TABLE Categoria (
    id_categoria INT NOT NULL,
    nombre_cat VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    -- relacion 1:N con PRODUCTO, una categoría tiene muchos productos
    PRIMARY KEY (id_categoria)
);

CREATE TABLE Proveedor (
    id_proveedor INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(100),
    -- relación muchos a muchos con PRODUCTO a través de SUMINISTRA
    PRIMARY KEY (id_proveedor)
);

CREATE TABLE Producto (
    id_producto INT NOT NULL,
    nombre_prod VARCHAR(150) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    id_categoria INT NOT NULL,
    PRIMARY KEY (id_producto),
    -- relación muchos a uno con CATEGORÍA, un producto pertenece a una categoría
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Suministra (
    id_proveedor INT NOT NULL,
    id_producto INT NOT NULL,
    PRIMARY KEY (id_proveedor, id_producto),
    -- atributos propios de la relación, ninguno visible en el diagrama
    FOREIGN KEY (id_proveedor) REFERENCES Proveedor(id_proveedor),
    FOREIGN KEY (id_producto)  REFERENCES Producto(id_producto)
);

CREATE TABLE Empleado (
    id_empleado INT NOT NULL,
    nombre_emp VARCHAR(150) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL,
    -- null si no tiene supervisor (empleado de nivel superior)
    id_supervisor INT,
    PRIMARY KEY (id_empleado),
    -- relacion uno a muchos consigo misma, un empleado puede supervisar a muchos otros empleados
    FOREIGN KEY (id_supervisor) REFERENCES Empleado(id_empleado)
);

CREATE TABLE Cliente (
    id_cliente INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    calle VARCHAR(200),
    ciudad VARCHAR(100),
    cod_postal VARCHAR(20),
    -- relación 1:N con PEDIDO, un cliente realiza muchos pedidos
    -- relaciones 1:1/1:N con TELEFONO y EMAIL, un cliente puede tener varios teléfonos y correos electrónicos
    PRIMARY KEY (id_cliente)
);

CREATE TABLE Telefono (
    id_tel INT NOT NULL,
    numero VARCHAR(30) NOT NULL,
    id_cliente INT NOT NULL,
    PRIMARY KEY (id_tel),
    -- relación muchos a uno con CLIENTE, un teléfono pertenece a un cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Email (
    id_email INT NOT NULL,
    correo VARCHAR(200) NOT NULL,
    id_cliente INT NOT NULL,
    PRIMARY KEY (id_email),
    -- relacion uno a muchos con CLIENTE, un cliente puede tener varios correos electrónicos
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Pedido (
    id_pedido INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    id_cliente INT NOT NULL,
    id_empleado INT NOT NULL,
    fecha_contrato DATE,
    fecha_proceso DATE,
    PRIMARY KEY (id_pedido),
    -- relación muchos a uno con CLIENTE, un pedido es realizado por un cliente
    FOREIGN KEY (id_cliente)  REFERENCES Cliente(id_cliente),
    -- relación muchos a uno con EMPLEADO, un pedido es procesado por un empleado
    FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
);

CREATE TABLE Contiene (
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unit DECIMAL(10, 2) NOT NULL,
    precio_costo DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_pedido, id_producto),
    -- relaciones muchos a muchos con PEDIDO y PRODUCTO, un pedido puede contener muchos productos y un producto puede estar en muchos pedidos
    FOREIGN KEY (id_pedido)   REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);