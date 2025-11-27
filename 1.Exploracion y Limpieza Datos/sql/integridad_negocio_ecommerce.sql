-- VERIFICAMOS INTEGRIDAD A NIVEL NEGOCIO

--Verificar que el total de la orden corresponda con el total del detalle de la orden (margen $1)
with total_por_orden as (
	select ordenid, sum(cantidad * preciounitario) as total
	from detalle_ordenes
	group by ordenid
	order by ordenid
)
select o.id, o.total as total_orden, tpo.total as total_orden_calculado from ordenes o
inner join total_por_orden tpo
on o.id = tpo.ordenid
where ABS(o.total - tpo.total) > 1
-- no coinciden los totales

--Verificar que el precio unitario del detalle de orden coincida con el precio unitario del producto
select p.id as Id_Producto, d.preciounitario as PrecioDetalle, p.precio as Precioproducto from detalle_ordenes d
inner join productos p on d.productoid = p.id
where d.preciounitario <> p.precio
-- no coinciden los precios unitarios

--Verificar que la cantidad de productos en el detalle de orden no sea mayor al stock de ese producto
select de.productoid, sum(de.cantidad) cantidad_calculada, p.stock from detalle_ordenes de
inner join Productos p
on de.productoid = p.id
group by de.productoid, P.STOCK
having (P.STOCK - sum(de.cantidad)) < 0
order by de.productoid --para todos los productos el detalle de venta supera la cantidad total que hay en stock

--Verificar que la cantidad de productos en el carrito no sea mayor al stock del producto
select c.productoid, sum(c.cantidad) total_producto_carrito, p.stock from carrito c
inner join productos p
on c.productoid = p.id
group by c.productoid, p.stock
having (p.STOCK - sum(c.cantidad)) < 0
order by c.productoid
-- solamente el producto 23 tiene un stock mayor a la cantidad total por producto del carrito

--Verificar que el monto pagado total por ordenid en las ordenes de metodospago coincida con el total de la orden
select o.id as ordenID, o.total as total_orden, sum(omp.montopagado) as total_metodo_pago
from ordenes_metodospago omp
inner join ordenes o
on omp.ordenid = o.id
group by o.id, o.total
having ABS(o.total - sum(omp.montopagado)) > 0
order by 1
--el monto total por metodo de pago por orden no coincide con el monto total de la orden