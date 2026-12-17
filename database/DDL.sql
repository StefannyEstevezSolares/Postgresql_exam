CREATE DATABASE hot_wheels;

-- Conectarse a la base de datos autonova.

CREATE TYPE condicion_vehiculo AS ENUM (
    'nuevo',
    'usado'
);

CREATE TYPE estado_vehiculo AS ENUM (
    'disponible',
    'reservado',
    'vendido'
);

CREATE TYPE estado_servicio AS ENUM (
    'programado',
    'en_proceso',
    'completado',
    'cancelado'
);

CREATE TYPE dia_semana AS ENUM (
    'lunes',
    'martes',
    'miercoles',
    'jueves',
    'viernes',
    'sabado',
    'domingo'
);

CREATE TYPE estado_prospecto AS ENUM (
    'nuevo',
    'contactado',
    'negociando',
    'convertido',
    'perdido'
);


CREATE TABLE departamentos (
    id_departamento SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE empleados (
    id_empleado SERIAL PRIMARY KEY,
    id_departamento INT NOT NULL REFERENCES departamentos(id_departamento),
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150),
    telefono VARCHAR(50),
    puesto VARCHAR(100) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    salario NUMERIC(10,2) NOT NULL
);

CREATE TABLE horarios_empleados (
    id_horario SERIAL PRIMARY KEY,
    id_empleado INT NOT NULL REFERENCES empleados(id_empleado),
    dia dia_semana NOT NULL,
    hora_entrada TIME NOT NULL,
    hora_salida TIME NOT NULL
);

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150),
    telefono VARCHAR(50),
    direccion TEXT,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

CREATE TABLE vehiculos (
    id_vehiculo SERIAL PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    anio INT NOT NULL,
    vin VARCHAR(50) UNIQUE NOT NULL,
    color VARCHAR(50),
    condicion condicion_vehiculo NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    estado estado_vehiculo DEFAULT 'disponible',
    kilometraje INT DEFAULT 0
);

CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_vehiculo INT NOT NULL UNIQUE REFERENCES vehiculos(id_vehiculo),
    id_cliente INT NOT NULL REFERENCES clientes(id_cliente),
    id_empleado INT NOT NULL REFERENCES empleados(id_empleado),
    fecha_venta DATE DEFAULT CURRENT_DATE,
    precio_venta NUMERIC(10,2) NOT NULL,
    porcentaje_comision NUMERIC(5,2) NOT NULL
);

CREATE TABLE servicios (
    id_servicio SERIAL PRIMARY KEY,
    id_vehiculo INT NOT NULL REFERENCES vehiculos(id_vehiculo),
    id_cliente INT NOT NULL REFERENCES clientes(id_cliente),
    fecha_servicio DATE DEFAULT CURRENT_DATE,
    tipo_servicio VARCHAR(100) NOT NULL,
    descripcion TEXT,
    costo NUMERIC(10,2) DEFAULT 0,
    estado estado_servicio DEFAULT 'completado'
);

CREATE TABLE empleados_servicios (
    id_servicio INT NOT NULL REFERENCES servicios(id_servicio),
    id_empleado INT NOT NULL REFERENCES empleados(id_empleado),
    horas_trabajadas NUMERIC(5,2),
    PRIMARY KEY (id_servicio, id_empleado)
);

CREATE TABLE proveedores (
    id_proveedor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    correo VARCHAR(150),
    telefono VARCHAR(50),
    direccion TEXT
);

CREATE TABLE repuestos (
    id_repuesto SERIAL PRIMARY KEY,
    id_proveedor INT NOT NULL REFERENCES proveedores(id_proveedor),
    nombre VARCHAR(100) NOT NULL,
    numero_repuesto VARCHAR(50) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    cantidad INT DEFAULT 0
);

CREATE TABLE repuestos_servicios (
    id_servicio INT NOT NULL REFERENCES servicios(id_servicio),
    id_repuesto INT NOT NULL REFERENCES repuestos(id_repuesto),
    cantidad INT NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (id_servicio, id_repuesto)
);

CREATE TABLE prospectos (
    id_prospecto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150),
    telefono VARCHAR(50),
    fecha_contacto DATE DEFAULT CURRENT_DATE,
    origen VARCHAR(50),
    estado estado_prospecto DEFAULT 'nuevo'
);

CREATE TABLE intereses_vehiculos (
    id_prospecto INT NOT NULL REFERENCES prospectos(id_prospecto),
    id_vehiculo INT NOT NULL REFERENCES vehiculos(id_vehiculo),
    fecha_interes DATE DEFAULT CURRENT_DATE,
    notas TEXT,
    PRIMARY KEY (id_prospecto, id_vehiculo)
);