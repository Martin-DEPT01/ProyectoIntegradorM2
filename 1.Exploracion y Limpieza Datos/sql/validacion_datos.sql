-- VERIFICAMOS SI NO HAY FILAS DUPLICADAS

CREATE OR REPLACE FUNCTION fn_registros_duplicados(nombre_tabla TEXT)
RETURNS INT AS $$
DECLARE
  CANTIDAD INT;
BEGIN

  EXECUTE format(
        'SELECT COUNT(*)
         FROM %I
         GROUP BY ROW(%I.*)
         HAVING COUNT(*) > 1',
         nombre_tabla, nombre_tabla) INTO CANTIDAD;
		 
  RETURN CANTIDAD;
END;
$$ LANGUAGE plpgsql;

select * from  fn_registros_duplicados('carrito');  --null
select * from  fn_registros_duplicados('categorias');  --null
select * from  fn_registros_duplicados('detalle_ordenes');  --null
select * from  fn_registros_duplicados('direcciones_envio');  --null
select * from  fn_registros_duplicados('historial_pagos');  --null
select * from  fn_registros_duplicados('metodo_pago');  --null
select * from  fn_registros_duplicados('ordenes');  --null
select * from  fn_registros_duplicados('ordenes_metodospago');  --null
select * from  fn_registros_duplicados('productos');  --null
select * from  fn_registros_duplicados('resenas_productos');  --null
select * from  fn_registros_duplicados('usuarios');  --null

--Concluimos que NO hay registros duplicados.


-- MAS VALIDACIONES DE DATOS:

-- Categorias : values(nombre, descripcion)
--eliminar registros con nombre de categoria nula
--verificar nombre no duplicado
DELETE FROM CATEGORIAS WHERE NOMBRE IS NULL;
SELECT NOMBRE, COUNT(*) FROM CATEGORIAS GROUP BY NOMBRE
HAVING COUNT(*) > 1;

-- Productos : values(nombre, descripcion, precio, stock, categoriaid)
--eliminar nombre o categoriaid o precio o total sea nulo
--update precio menor a 0 hacerlo positivo con su valor absoluto
--update stock menor a 0 ponerlo en 0
DELETE FROM PRODUCTOS WHERE NOMBRE IS NULL OR DESCRIPCION IS NULL OR PRECIO IS NULL OR STOCK IS NULL OR CATEGORIAID IS NULL;
UPDATE PRODUCTOS
SET PRECIO = ABS(PRECIO)
WHERE PRECIO < 0;
UPDATE PRODUCTOS
SET STOCK = 0
WHERE STOCK < 0;

-- ordenes : values(usuarioid, fechaorden, total, estado)
--eliminar usuarioid o fechaorden o total o estado nulo
--verificar fechaorden con fecha futura
DELETE FROM ordenes WHERE usuarioid IS NULL OR fechaorden IS NULL OR total IS NULL OR estado IS NULL;
SELECT * FROM ordenes WHERE fechaorden > NOW();

-- detalle_ordenes : values(ordenid, productoid, cantidad, preciounitario)
--eliminar ordenid o productoid o cantidad o preciounitario nulo
DELETE FROM detalle_ordenes WHERE ordenid IS NULL OR productoid IS NULL OR cantidad IS NULL OR preciounitario IS NULL;

-- direcciones_envio : values(usuarioid, calle, ciudad, departamenteo, provincia, distrito, estado, codigopostal, pais)
--verificar usuarioid duplicado
--eliminar usuarioid o calle o codigopostal o pais nulo
SELECT usuarioid, COUNT(*) FROM direcciones_envio GROUP BY usuarioid HAVING COUNT(*) > 1;
DELETE FROM direcciones_envio WHERE usuarioid IS NULL OR calle IS NULL OR codigopostal IS NULL OR pais IS NULL;

-- carrito : values(usuarioid, productoid, cantidad, fechaagregado)
--eliminar usuarioid o produtoid o cantidad o fechaagregado nulo
--verificar fechaagregado sin fecha futura
--update cantidad negativo por su absoluto
DELETE FROM carrito WHERE usuarioid IS NULL OR productoid IS NULL OR cantidad IS NULL OR fechaagregado IS NULL;
SELECT * FROM carrito WHERE fechaagregado > NOW();
UPDATE carrito
SET cantidad = ABS(cantidad)
WHERE cantidad < 0;

-- metodo_pago : values(nombre, descripcion)
--verificar nombre duplicado o nulo
SELECT nombre, COUNT(*) FROM metodo_pago GROUP BY nombre HAVING COUNT(*) > 1;
DELETE FROM metodo_pago WHERE nombre IS NULL;

-- ordenes_metodospago : values(ordenid, metodopagoid, montopagado)
--eliminar ordenid o metodopagoid o montopagado nulo
DELETE FROM ordenes_metodospago WHERE ordenid IS NULL OR metodopagoid IS NULL OR montopagado IS NULL;

-- resenas_productos : values(usuarioid, productoid, calificacion, comentario)
--eliminar usuarioid o productoid nulo
--verificar calificacion fuera de rango
DELETE FROM resenas_productos WHERE usuarioid IS NULL OR productoid IS NULL;
SELECT DISTINCT CALIFICACION FROM resenas_productos; --todas dentro del rango 1-5

-- historial_pagos : values(ordenid, metodopagoid, monto, fechapago, estadopago)
--verificar fechapago sin fecha futura
SELECT * FROM historial_pagos WHERE fechapago > NOW();