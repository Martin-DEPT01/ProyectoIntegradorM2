--INTEGRIDAD REFERENCIAL

--1. verificar productos con categoriaid inexistente
select p.id as producto_id from productos p
left join categorias c on p.categoriaid = c.id
where c.id is NULL

--2. verificar categorias con producto inexistente
select c.id as categoria_id from productos p
right join categorias c on p.categoriaid = c.id
where p.id is NULL

--3. verificar ordenes con usuarioid inexistente
select o.id as orden_id from ordenes o
left join usuarios u on o.usuarioid = u.id
where u.id is NULL

--4. verificar ordenes sin detalle de orden y sin ordenes_metodospago
select o.id from ordenes o
left join detalle_ordenes d on d.ordenid = o.id
where d.ordenid is NULL
order by o.id --hay 9000 ordenes que no tienen detalle de orden asociado

select o.id from ordenes o
left join ordenes_metodospago omp on omp.ordenid = o.id
where omp.ordenid is NULL

--5. verificar detalle de ordenes con ordenid o productoid inexistentes
select * from detalle_ordenes d
left join ordenes o on d.ordenid = o.id
where o.id is NULL

select * from detalle_ordenes d
left join productos p on d.productoid = p.id
where p.id is NULL

--6. verificar direcciones de envio con usuarioid inexistene
select * from direcciones_envio de
left join Usuarios u on de.usuarioid = u.id
where u.id is NULL

--7. verificar usuarios sin direccion
select u.id from Usuarios u
left join direcciones_envio de on de.usuarioid = u.id
where de.usuarioid is NULL

--8. verificar carrito con usuarioid o productoid inexistente
select * from carrito ca
left join Usuarios u on ca.usuarioid = u.id
where u.id is NULL

select * from carrito ca
left join productos p on ca.productoid = p.id
where p.id is NULL

--9. verificar ordenes metodospago con ordenid o metodopagoid inexistente
select * from ordenes_metodospago omp
left join ordenes o on omp.ordenid = o.id
where o.id is NULL

select * from ordenes_metodospago omp
left join metodo_pago mp on omp.metodopagoid = mp.id
where mp.id is NULL

--10. verificar ordenid sin ordenes metodopago
select o.id from ordenes_metodospago omp
right join ordenes o on omp.ordenid = o.id
where omp.ordenid is NULL

--11. verificar resenas productos con usuarioid o productoid inexistente
select * from resenas_productos rp
left join usuarios u on rp.usuarioid = u.id
where u.id is NULL

select * from resenas_productos rp
left join productos p on rp.productoid = p.id
where p.id is NULL

--12. verificar historial pagos con ordenid o metodopagoid inexistente
select * from historial_pagos hp
left join ordenes o on hp.ordenid = o.id
where o.id is NULL

select * from historial_pagos hp
left join metodo_pago mp on hp.metodopagoid = mp.id
where mp.id is NULL

--13. verificar ordenes con historial de pagos inexistente
select o.id from historial_pagos hp
right join ordenes o on hp.ordenid = o.id
where hp.ordenid is NULL
