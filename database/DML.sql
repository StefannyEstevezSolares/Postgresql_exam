-- DEPARTAMENTOS

INSERT INTO departamentos (nombre) VALUES
('Ventas'),
('Servicio');


-- EMPLEADOS

INSERT INTO empleados
(id_departamento, nombre, apellido, correo, telefono, puesto, fecha_contratacion, salario)
VALUES
(1, 'Ana', 'Lopez', 'ana@hotwheels.com', '5551001', 'Vendedora', '2022-03-10', 6500),
(1, 'Carlos', 'Mendez', 'carlos@hotwheels.com', '5551002', 'Vendedor', '2021-08-15', 7000),
(2, 'Luis', 'Garcia', 'luis@hotwheels.com', '5552001', 'Mecanico', '2020-05-20', 6000),
(2, 'Maria', 'Perez', 'maria@hotwheels.com', '5552002', 'Tecnica', '2023-01-12', 6200);


-- HORARIOS DE EMPLEADOS

INSERT INTO horarios_empleados
(id_empleado, dia, hora_entrada, hora_salida)
VALUES
(1, 'lunes', '08:00', '17:00'),
(1, 'martes', '08:00', '17:00'),
(2, 'lunes', '09:00', '18:00'),
(2, 'miercoles', '09:00', '18:00'),
(3, 'lunes', '08:00', '17:00'),
(3, 'martes', '08:00', '17:00'),
(4, 'miercoles', '08:00', '17:00'),
(4, 'jueves', '08:00', '17:00');


-- CLIENTES

INSERT INTO clientes
(nombre, apellido, correo, telefono, direccion)
VALUES
('Sofia', 'Ramirez', 'sofia@email.com', '5553001', 'Zona 10'),
('Diego', 'Hernandez', 'diego@email.com', '5553002', 'Zona 1'),
('Elena', 'Castillo', 'elena@email.com', '5553003', 'Zona 5'),
('Mario', 'Fuentes', 'mario@email.com', '5553004', 'Zona 4');


-- VEHICULOS

INSERT INTO vehiculos
(marca, modelo, anio, vin, color, condicion, precio, estado, kilometraje)
VALUES
('Toyota', 'Corolla', 2024, 'VIN-AUTO-0001', 'Blanco', 'nuevo', 24500, 'vendido', 0),
('Honda', 'Civic', 2023, 'VIN-AUTO-0002', 'Negro', 'usado', 19800, 'vendido', 12500),
('Mazda', 'CX-5', 2025, 'VIN-AUTO-0003', 'Rojo', 'nuevo', 31500, 'disponible', 0),
('Hyundai', 'Tucson', 2022, 'VIN-AUTO-0004', 'Gris', 'usado', 22000, 'disponible', 28000),
('Kia', 'Sportage', 2024, 'VIN-AUTO-0005', 'Azul', 'nuevo', 28700, 'reservado', 0),
('Nissan', 'Sentra', 2021, 'VIN-AUTO-0006', 'Plateado', 'usado', 16500, 'vendido', 35000);


-- VENTAS

INSERT INTO ventas
(id_vehiculo, id_cliente, id_empleado, fecha_venta, precio_venta, porcentaje_comision)
VALUES
(1, 1, 1, CURRENT_DATE - 20, 24000, 3.00),
(2, 2, 2, CURRENT_DATE - 10, 19500, 3.50),
(6, 1, 1, CURRENT_DATE - 180, 16000, 3.00);


-- SERVICIOS

INSERT INTO servicios
(id_vehiculo, id_cliente, fecha_servicio, tipo_servicio, descripcion, costo, estado)
VALUES
(1, 1, CURRENT_DATE - 12, 'Cambio de aceite', 'Cambio de aceite y filtro', 75, 'completado'),
(2, 2, CURRENT_DATE - 8, 'Revision de frenos', 'Revision y cambio de pastillas', 180, 'completado'),
(4, 3, CURRENT_DATE - 3, 'Mantenimiento general', 'Revision general del vehiculo', 120, 'completado'),
(6, 1, CURRENT_DATE - 30, 'Rotacion de llantas', 'Rotacion y revision de presion', 45, 'completado');


-- EMPLEADOS QUE REALIZARON LOS SERVICIOS

INSERT INTO empleados_servicios
(id_servicio, id_empleado, horas_trabajadas)
VALUES
(1, 3, 1.5),
(2, 3, 2.0),
(2, 4, 1.0),
(3, 4, 1.5),
(4, 3, 1.0);


-- PROVEEDORES

INSERT INTO proveedores
(nombre, contacto, correo, telefono, direccion)
VALUES
('AutoParts Central', 'Rosa Diaz', 'ventas@autoparts.com', '5554001', 'Zona Industrial'),
('Motor Supply', 'Pedro Leon', 'pedidos@motorsupply.com', '5554002', 'Zona Comercial');


-- REPUESTOS

INSERT INTO repuestos
(id_proveedor, nombre, numero_repuesto, precio, cantidad)
VALUES
(1, 'Filtro de aceite', 'REP-001', 12.50, 40),
(1, 'Pastillas de freno', 'REP-002', 48.00, 20),
(2, 'Aceite de motor', 'REP-003', 32.00, 35),
(2, 'Filtro de aire', 'REP-004', 18.00, 25);


-- REPUESTOS UTILIZADOS EN SERVICIOS

INSERT INTO repuestos_servicios
(id_servicio, id_repuesto, cantidad, precio)
VALUES
(1, 1, 1, 12.50),
(1, 3, 4, 32.00),
(2, 2, 1, 48.00),
(3, 4, 1, 18.00);


-- PROSPECTOS

INSERT INTO prospectos
(nombre, apellido, correo, telefono, fecha_contacto, origen, estado)
VALUES
('Valeria', 'Morales', 'valeria@email.com', '5555001', CURRENT_DATE - 2, 'Pagina web', 'contactado'),
('Andres', 'Vega', 'andres@email.com', '5555002', CURRENT_DATE - 5, 'Redes sociales', 'nuevo'),
('Camila', 'Reyes', 'camila@email.com', '5555003', CURRENT_DATE - 1, 'Concesionario', 'negociando');


-- VEHICULOS DE INTERES DE LOS PROSPECTOS

INSERT INTO intereses_vehiculos
(id_prospecto, id_vehiculo, notas)
VALUES
(1, 3, 'Interesada en Mazda CX-5'),
(1, 5, 'Tambien le interesa Kia Sportage'),
(2, 4, 'Busca un SUV usado'),
(3, 3, 'Solicito una prueba de manejo');