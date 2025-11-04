drop database if exists Sabritas;
create database Sabritas;
use Sabritas;

create table Productos(
					   id  int auto_increment primary key not null, 
					   Nombre varchar(15) default 'Cheetos' not null, 
					   Precio decimal(10,2) not null,
					   ProducidoAlDia bigint not null, 
                       Tipo varchar(25) default 'Papas' not null, 
                       Sabor varchar (25) default 'Flamenighot' not null, 
                       Caducidad varchar(25) not null,
                       Peso varchar(55) not null);
insert into Productos(Nombre, precio,ProducidoAlDia,Tipo,Sabor,Caducidad,Peso) values
(default,25.10, 6550, 'BotanaDeMaiz', default,'25/12/2025','35g'),
('Doritos',15.50, 16550, 'BotanaDeMaiz','Incognita','15/10/2025','25g'),
(default,25.10, 26550, 'BotanaDeMaiz', 'Queso','25/02/2026','35g'),
(default,15.10, 5550, 'BotanaDeMaiz', 'Hamburguesa','5/12/2025','25g'),
('Sabritas',20.10, 8550, 'BatanaDePapas', default,'25/12/2025','25g'),
(default,25.10, 13550, 'BotanaDeMaiz', 'Queso_y_Chile','25/12/2025','25g'),
('Rufles',50.10, 40550, 'BatanaDePapas', default,'5/12/2025','135g'),
('Rufles',25.10, 140550, 'BatanaDePapas', 'Queso','5/2/2026','35g'),
('Kkang',20.10, 49550, 'Kakahuates', default,'5/01/2026','25g'),
('Rufles',50.10, 40550, 'BatanaDePapas', 'Habenero','5/02/2026','135g');
describe Productos;
select * from Productos;
select * from Productos where ProducidoAlDia >=6550;
select max(Precio) from Productos;
select min(Precio) from Productos;
select avg(Precio) from Productos;
select * from Productos order by Precio desc;
select * from Productos order by ProducidoAlDia asc;
update Productos set ProducidoAlDia = ProducidoAlDia + 1000 where id between 1 and 15;
delete from Productos where id > 5;
alter table productos modify column precio decimal(10,2) not null;
alter table productos add column proveedor varchar(40) default 'Sabritas SA de CV' not null;
alter table productos add column descuento decimal(5,2) default 0.00 not null;
alter table productos drop column tipo;
select * from productos;

create table Emplea2(
					id  int auto_increment primary key not null,
					Nombre varchar(15) not null, 
					Salario decimal(10,2) default'10000.50' not null,
					Edad bigint not null, Puesto varchar(35) not null, 
					Turno varchar(25) default 'Matutino' not null,
                    Area varchar(55) default 'Produccion' not null);
insert into Emplea2 (Nombre,Salario,Edad,Puesto,Turno,Area) values 
('Shoma', 15000.60, 25, 'Repartidor', default, 'Distribución'),
('Hanto', 25000.70, 28, 'OperadorDeMaquina', 'Vespertino', default),
('Sachika', 35000.50, 27, 'Supervisora', 'Mixto', 'Control de Calidad'),
('Rakia', 30000.40, 26, 'Empacador',default, 'Empaque'),
('Kaito', 20000.50, 29, 'TécnicoDeMantenimiento', 'Vespertino', 'Mantenimiento'),
('Luka', 25000.10, 26, 'EncargadaDeVentas', default, 'Ventas'),
('Meiko', 35000.60, 35, 'GerenteDePlanta',default, 'Administración'),
('Rin', 2500.60, 20, 'AyudanteDeEmpaque', default, 'Empaque'),
('Len', 2600.50, 20, 'AyudanteDeAlmacen',default, 'Almacén'),
('Miku', 25000.50, 24, 'Analista de Marketing', 'Mixto', 'Marketing');
describe Emplea2;
select * from Emplea2;
select * from Emplea2 where Salario >= 15000;
select max(Salario) from Emplea2;
select min(Salario) from Emplea2;
select avg(Salario) from Emplea2;
select * from Emplea2 order by Salario desc;
select * from Emplea2 order by Edad asc;
update Emplea2 set Salario = Salario + 10000 where id between 1 and 10;
delete from Emplea2 where id < 5;
alter table Emplea2 modify column Edad int not null;
alter table Emplea2 add column Correo varchar(50) default 'sincorreo@sabritas.com' not null;
alter table Emplea2 drop column Turno;
select * from Emplea2;

create table clientes(
  id int auto_increment primary key not null,
  nombre varchar(50) not null,
  productoadquirido varchar(40) default 'Cheetos' not null,
  telefono bigint not null,
  correo varchar(50) not null,
  direccion varchar(80) default 'Perinorte' not null,
  ciudad varchar(40) default 'CDMX',
  cantadquirida int default 50000 not null
);
insert into clientes (nombre, productoadquirido, telefono, correo, direccion, ciudad, cantadquirida) values
('Liverpool', 'Doritos', 5560171315, 'Liverpool@gmail.com', default, default, default),
('BodegaAurrera', default, 5575171355, 'Aurrera@gmail.com', default, 'AguasCalientes', 44500),
('Costco', default, 5565171311, 'Costco@gmail.com', default, 'EstadoDeMexico', default),
('Sam''sClub', default, 5547171819, 'Samsclub@gmail.com', 'Perisur', default, default),
('Oxxo', 'Rufles', 5580171399, 'Oxxo@gmail.com', 'Naucalpan', default, 35000),
('Walmart', default, 5561171200, 'Walmart@gmail.com', 'Perinorte', default, 65090),
('Soriana', 'Sabritas', 5572171255, 'Soriana@gmail.com', 'Tlalnepantla', 'Estado de Mexico', 48320),
('La Comer', 'Doritos', 5563171988, 'Lacomer@gmail.com', 'Santa Fe', default, 52500),
('7-Eleven', 'Rufles', 5579171999, '7eleven@gmail.com', 'Interlomas', default, 41000),
('Chedraui', 'Paketaxo', 5548171811, 'Chedraui@gmail.com', 'Cuautitlan Izcalli', 'Estado de Mexico', 55000);
describe clientes;
select * from clientes;
select * from clientes where cantadquirida < 52500;
select max(cantadquirida) from clientes;
select min(cantadquirida) from clientes;
select avg(cantadquirida) from clientes;
select * from clientes order by cantadquirida desc;
select * from clientes order by id asc;
update clientes set cantadquirida = cantadquirida + 5000 where id between 1 and 5;
delete from clientes where id < 5;
alter table clientes modify column telefono bigint not null;
alter table clientes add column descuento decimal(5,2) default 0.00 not null;
select * from clientes;
alter table clientes drop column telefono;
select * from clientes;

create table proveedores(
    id int auto_increment primary key not null,
    nombre varchar(50) not null,
    producto_suministrado varchar(40) not null,
    telefono bigint not null,
    correo varchar(50) default 'sincorreo@proveedor.com' not null,
    direccion varchar(80) default 'Centro de Distribución' not null,
    ciudad varchar(40) default 'CDMX' not null,
    cantidad_suministrada int default 100000 not null
);
insert into proveedores (nombre, producto_suministrado, telefono, correo, direccion, ciudad, cantidad_suministrada) values
('FritoMex','Papa Natural',5580171366,'fritomex@gmail.com','Zona Industrial',default,85000),
('Aceites del Valle','Aceite Vegetal',5532171455,'aceitesvalle@gmail.com','Naucalpan','Estado de México',default),
('Salinera MX','Sal Refinada',5578171122,'salineramx@gmail.com','Guadalajara','Jalisco',default),
('Colorantes Plus','Colorante Alimenticio',5541171399,'colorantesplus@gmail.com','Tlaquepaque','Jalisco',78000),
('Empaques Total','Bolsas Plásticas',5589171188,'empaquestotal@gmail.com',default,default,95000),
('Sabores del Sur','Saborizante Queso',5560171523,'saboresur@gmail.com','Monterrey','Nuevo León',default),
('Condimex','Condimentos',5575171777,'condimex@gmail.com','Puebla','Puebla',97000),
('Granos del Bajío','Maíz',5581171555,'granosbajio@gmail.com','León','Guanajuato',default),
('Químicos del Norte','Preservantes',5530171666,'quimicosnorte@gmail.com','Saltillo','Coahuila',default),
('SabriPack','Empaques Impresos',5549171333,'sabripack@gmail.com','Toluca','Estado de México',88000);
describe proveedores;
select * from proveedores;
select * from proveedores where cantidad_suministrada < 90000;
select max(cantidad_suministrada) from proveedores;
select min(cantidad_suministrada) from proveedores;
select avg(cantidad_suministrada) from proveedores;
select * from proveedores order by cantidad_suministrada desc;
select * from proveedores order by id asc;
update proveedores set cantidad_suministrada = cantidad_suministrada + 15000 where id between 1 and 5;
delete from proveedores where id > 5;
alter table proveedores modify column telefono bigint not null;
alter table proveedores add column descuento decimal(5,2) default 0.00 not null;
select * from proveedores;
alter table proveedores drop column cantidad_suministrada;
select * from proveedores;