-- VERIFICAMOS QUE LAS TABLAS ESTEN CARGADAS:

select 'carrito' as tabla, COUNT(*) as cantidad_registros from carrito UNION
select 'categorias' as tabla, COUNT(*) as cantidad_registros from categorias UNION
select 'detalle_ordenes' as tabla, COUNT(*) as cantidad_registros from detalle_ordenes UNION
select 'direcciones_envio' as tabla, COUNT(*) as cantidad_registros from direcciones_envio UNION
select 'historial_pagos' as tabla, COUNT(*) as cantidad_registros from historial_pagos UNION
select 'metodo_pago' as tabla, COUNT(*) as cantidad_registros from metodo_pago UNION
select 'ordenes' as tabla, COUNT(*) as cantidad_registros from ordenes UNION
select 'ordenes_metodospago' as tabla, COUNT(*) as cantidad_registros from ordenes_metodospago UNION
select 'productos' as tabla, COUNT(*) as cantidad_registros from productos UNION
select 'resenas_productos' as tabla, COUNT(*) as cantidad_registros from resenas_productos UNION
select 'usuarios' as tabla, COUNT(*) as cantidad_registros from usuarios;


-- UNA PRIMERA EXPLORACION PARA VALIDAR LOS TIPOS DE DATOS:

select * from carrito;
select * from categorias;
select * from detalle_ordenes;
select * from direcciones_envio;
select * from historial_pagos;
select * from metodo_pago;
select * from ordenes;
select * from ordenes_metodospago;
select * from productos;
select * from resenas_productos;
select * from usuarios;

--carrito: fechaagregado to TIMESTAMP
--detalle_ordenes: preciounitario to NUMERIC
SELECT MAX(LENGTH(SPLIT_PART(preciounitario::text, '.', 2))) AS max_decimales
FROM detalle_ordenes
WHERE preciounitario::text LIKE '%.%'; --el campo preciounitario tiene maximo 2 decimales

--historial_pagos: monto to NUMERIC, fechapago to TIMESTAMP
SELECT MAX(LENGTH(SPLIT_PART(monto::text, '.', 2))) AS max_decimales
FROM historial_pagos
WHERE monto::text LIKE '%.%'; --el campo monto tiene maximo 2 decimales

--ordenes: fechaorden to TIMESTAMP, total to NUMERIC
SELECT MAX(LENGTH(SPLIT_PART(total::text, '.', 2))) AS max_decimales
FROM ordenes
WHERE total::text LIKE '%.%'; --el campo total tiene maximo 2 decimales

--ordenes_metodospago: montopagado to NUMERIC
SELECT MAX(LENGTH(SPLIT_PART(montopagado::text, '.', 2))) AS max_decimales
FROM ordenes_metodospago
WHERE montopagado::text LIKE '%.%'; --el campo montopagado tiene maximo 2 decimales

--productos: precio to NUMERIC
SELECT MAX(LENGTH(SPLIT_PART(precio::text, '.', 2))) AS max_decimales
FROM productos
WHERE precio::text LIKE '%.%'; --el campo precio tiene maximo 2 decimales

--resenas_productos: fecha to TIMESTAMP


--Realizamos los alter correspondientes para mantener la integridad semantica:
ALTER TABLE carrito
ALTER COLUMN fechaagregado TYPE TIMESTAMP
USING fechaagregado::timestamp;

ALTER TABLE detalle_ordenes
ALTER COLUMN preciounitario TYPE NUMERIC(10,2);

ALTER TABLE historial_pagos
ALTER COLUMN fechapago TYPE TIMESTAMP
USING fechapago::timestamp,
ALTER COLUMN monto TYPE NUMERIC(10,2);

ALTER TABLE ordenes
ALTER COLUMN fechaorden TYPE TIMESTAMP
USING fechaorden::timestamp,
ALTER COLUMN total TYPE NUMERIC(10,2);

ALTER TABLE ordenes_metodospago
ALTER COLUMN montopagado TYPE NUMERIC(10,2);

ALTER TABLE productos
ALTER COLUMN precio TYPE NUMERIC(10,2);

ALTER TABLE resenas_productos
ALTER COLUMN fecha TYPE TIMESTAMP
USING fecha::timestamp;

COMMIT;