-- 1. MOSTRAR VEHICULOS DISPONIBLES

SELECT *
FROM vehiculos
WHERE estado = 'disponible';


-- 2. CLIENTES CON COMPRAS RECIENTES Y VEHICULOS COMPRADOS

SELECT
    clientes.nombre,
    clientes.apellido,
    vehiculos.marca,
    vehiculos.modelo,
    ventas.fecha_venta,
    ventas.precio_venta
FROM ventas
JOIN clientes
    ON ventas.id_cliente = clientes.id_cliente
JOIN vehiculos
    ON ventas.id_vehiculo = vehiculos.id_vehiculo
WHERE ventas.fecha_venta >= CURRENT_DATE - 30;


-- 3. HISTORIAL DE SERVICIOS DE UN VEHICULO
-- Se puede cambiar el VIN para consultar otro vehiculo.

SELECT
    vehiculos.marca,
    vehiculos.modelo,
    servicios.tipo_servicio,
    servicios.fecha_servicio,
    empleados.nombre,
    empleados.apellido
FROM servicios
JOIN vehiculos
    ON servicios.id_vehiculo = vehiculos.id_vehiculo
JOIN empleados_servicios
    ON servicios.id_servicio = empleados_servicios.id_servicio
JOIN empleados
    ON empleados_servicios.id_empleado = empleados.id_empleado
WHERE vehiculos.vin = 'VIN-AUTO-0002'
ORDER BY servicios.fecha_servicio;


-- 4. PROVEEDORES CUYOS REPUESTOS FUERON UTILIZADOS

SELECT DISTINCT
    proveedores.nombre AS proveedor,
    repuestos.nombre AS repuesto
FROM proveedores
JOIN repuestos
    ON proveedores.id_proveedor = repuestos.id_proveedor
JOIN repuestos_servicios
    ON repuestos.id_repuesto = repuestos_servicios.id_repuesto;


-- 5. COMISIONES DE LOS EMPLEADOS DE VENTAS
-- Mostrar las comisiones del año actual.

SELECT
    empleados.nombre,
    empleados.apellido,
    SUM(ventas.precio_venta * ventas.porcentaje_comision / 100) AS comision_total
FROM empleados
JOIN departamentos
    ON empleados.id_departamento = departamentos.id_departamento
JOIN ventas
    ON empleados.id_empleado = ventas.id_empleado
WHERE departamentos.nombre = 'Ventas'
AND EXTRACT(YEAR FROM ventas.fecha_venta) = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY empleados.id_empleado, empleados.nombre, empleados.apellido;


-- 6. SERVICIOS REALIZADOS POR UN EMPLEADO
-- Cambiar el ID para consultar otro empleado.

SELECT
    empleados.nombre,
    empleados.apellido,
    vehiculos.marca,
    vehiculos.modelo,
    servicios.tipo_servicio,
    servicios.fecha_servicio
FROM empleados
JOIN empleados_servicios
    ON empleados.id_empleado = empleados_servicios.id_empleado
JOIN servicios
    ON empleados_servicios.id_servicio = servicios.id_servicio
JOIN vehiculos
    ON servicios.id_vehiculo = vehiculos.id_vehiculo
WHERE empleados.id_empleado = 3;


-- 7. PROSPECTOS Y VEHICULOS EN LOS QUE ESTAN INTERESADOS

SELECT
    prospectos.nombre,
    prospectos.apellido,
    prospectos.correo,
    prospectos.estado,
    vehiculos.marca,
    vehiculos.modelo,
    vehiculos.precio
FROM prospectos
JOIN intereses_vehiculos
    ON prospectos.id_prospecto = intereses_vehiculos.id_prospecto
JOIN vehiculos
    ON intereses_vehiculos.id_vehiculo = vehiculos.id_vehiculo;


-- 8. EMPLEADOS DEL DEPARTAMENTO DE SERVICIO Y SUS HORARIOS

SELECT
    empleados.nombre,
    empleados.apellido,
    empleados.puesto,
    horarios_empleados.dia,
    horarios_empleados.hora_entrada,
    horarios_empleados.hora_salida
FROM empleados
JOIN departamentos
    ON empleados.id_departamento = departamentos.id_departamento
JOIN horarios_empleados
    ON empleados.id_empleado = horarios_empleados.id_empleado
WHERE departamentos.nombre = 'Servicio';


-- 9. VEHICULOS VENDIDOS DENTRO DE UN RANGO DE PRECIOS
-- Cambiar rango de precios como se necesite.


SELECT
    vehiculos.marca,
    vehiculos.modelo,
    ventas.precio_venta,
    ventas.fecha_venta
FROM ventas
JOIN vehiculos
    ON ventas.id_vehiculo = vehiculos.id_vehiculo
WHERE ventas.precio_venta BETWEEN 15000 AND 25000;


-- 10. CLIENTES QUE HAN REALIZADO MAS DE UNA COMPRA

SELECT
    clientes.nombre,
    clientes.apellido,
    COUNT(ventas.id_venta) AS total_compras
FROM clientes
JOIN ventas
    ON clientes.id_cliente = ventas.id_cliente
GROUP BY clientes.id_cliente, clientes.nombre, clientes.apellido
HAVING COUNT(ventas.id_venta) > 1;