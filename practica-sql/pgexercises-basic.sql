-- Ejercicios de pgexercises.com Nivel Basic

--Ejercicio 1 (Visualizar todos los elementos de una tabla)
select * from cd.facilities;

--Ejercicio 2 (Visualizar solo dos columnas de una tabla)
SELECT name, membercost from cd.facilities;

--Ejercicio 3 (Visualizar qué instalaciones reciben un cobro)
select * from cd.facilities
where membercost != 0;

--Ejercicio 4 (Visualizar el costo de la instalación que si tenga tarifa cargada y que sea menos de 1/50 del mantenimiento mensual)
select facid, name, membercost, monthlymaintenance from cd.facilities
where membercost != 0 and membercost < (monthlymaintenance /50);

--Ejercicio 5 (Visualizar todas las instalaciones que tengan el nombre Tennis no importando el lugar donde se encuentre)
select * from cd.facilities
where name like '%Tennis%';

--Ejercicio 6 (Solo ver los datos de las instalaciones con numeros 1 y 5 únicamente)
select * from cd.facilities
where facid in (1,5);

--Ejercicio 7 (Mostrar una tabla que dependiendo de el precio de mantenimiento, se clasifica en caro o barato)
select name, 
case when (monthlymaintenance > 100) then 'expensive'
	else 'cheap'
end as cost
from cd.facilities;

--Ejercicio 8 (Mostrar las personas que se registraron apartir de septiembre del 2012)
select memid, surname, firstname, joindate from cd.members 
where joindate >= '2012-09-01'; --USO DE TIMESTAMP: EL DATO SE GUARDA COMO 2012-08-31 19:32:05




