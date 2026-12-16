-- supprimer la base de donnes si deja exist
DROP DATABASE IF EXISTS delivery_service;
-- creation de database
create database delivery_service;
-- utiliser la base de donnes
use delivery_service;
-- create tables dans la base de donnes
--  pour supprimer le tableau si deja trouver
drop table if exists  couriers;
-- la creation de la table couriers
create table  couriers(
    id_courier int primary key  auto_increment,
    name varchar(100) not null unique ,
    phone varchar(20) not null,
    vehicle_type enum('motorcycle','car') not null,
    description text
);
-- pour supprimer la table
drop table  if exists deliveries;
-- la creation de la table deliveries
create table deliveries(
    id_deliver int  primary key auto_increment,
    courier_id int not null,
    order_reference int not null,
    description text not null ,
    amount decimal(10,2) not null check ( amount>0 ),
    status enum('pending','delivered') not null,
    delivery_date date not null,
    foreign key (courier_id) references couriers(id_courier) on update cascade
);