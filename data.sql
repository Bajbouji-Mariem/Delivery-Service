
-- Insertion et manipulation des données
-- ajouter sur le table couriers
insert into couriers values
(null,'ali mohib','0678990809','car','livreur avec 2 annees d''experience'),
(null,'mariem bahij','0678987907','motorcycle',null),
(null,'kamal guardi','0678997768','motorcycle','livreur avec 5 annees d''experience'),
(null,'zohir malik','0678995567','car',null),
(null,'mohemmed ibali','0678998943','motorcycle','livreur avec 8 annees d''experience'),
(null,'hajar imlil','0678992134','motorcycle','livreur avec 3 annees d''experience'),
(null,'zakaria jamal','0672345567','car',null),
(null,'mohemmed kabir','0673487943','car','livreur avec 8 annees d''experience'),
(null,'imane amani','0675647134','motorcycle','livreur avec 3 annees d''experience');



truncate table deliveries;
-- ajouter les donnes dans la table delivers
INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
(1001, 'Commande de telephone', 250.00, 'delivered', '2026-12-01', 1),
(1002, 'Commande de chaussures', 450.00, 'pending', '2026-11-02', 2),
(1003, 'Commande de livres', 120.00, 'delivered', '2026-02-03', 1),
(1004, 'Commande de telephone', 1800.00, 'pending', '2026-02-04', 3),
(1005, 'Commande de produits alimentaires', 320.50, 'delivered', '2026-12-05', 2),
(1006, 'Commande de meubles', 2500.00, 'pending', '2026-05-06', 3),
(1007, 'Commande de fournitures scolaires', 95.00, 'delivered', '2026-08-07', 1),
(1008, 'Commande de cosmetiques', 180.00, 'pending', '2026-12-08', 2),
(1009, 'Commande de materiel informatique', 3200.00, 'delivered', '2026-10-09', 3),
(1010, 'Commande de livres et cahiers', 150.00, 'pending', '2026-01-10', 1),
(1011, 'Commande de chaussures', 250.00, 'delivered', '2026-02-01', 1),
(1012, 'Commande de chaussures', 450.00, 'pending', '2026-03-02', 2),
(1013, 'Commande de livres', 120.00, 'delivered', '2026-03-03', 1),
(1014, 'Commande de telephone', 1800.00, 'pending', '2026-11-04', 3),
(1015, 'Commande de chaussures', 320.50, 'delivered', '2026-07-05', 2),
(1016, 'Commande de meubles', 2500.00, 'pending', '2026-06-06', 3),
(1017, 'Commande de fournitures scolaires', 95.00, 'delivered', '2026-09-07', 1),
(1018, 'Commande de cosmetiques', 180.00, 'pending', '2026-04-08', 2),
(1019, 'Commande de materiel informatique', 3200.00, 'delivered', '2026-01-09', 3),
(1020, 'Commande de livres et cahiers', 150.00, 'pending', '2026-12-10', 1),
(1021, 'Commande de chaussures', 250.00, 'delivered', '2026-02-01', 1),
(1022, 'Commande de chaussures', 450.00, 'pending', '2026-10-02', 2),
(1023, 'Commande de livres', 120.00, 'delivered', '2026-11-03', 1),
(1024, 'Commande de telephone', 1800.00, 'pending', '2026-10-04', 3),
(1025, 'Commande de produits alimentaires', 320.50, 'delivered', '2026-02-05', 2),
(1026, 'Commande de chaussures', 2500.00, 'pending', '2026-01-06', 3),
(1027, 'Commande de fournitures scolaires', 95.00, 'delivered', '2026-09-07', 1),
(1028, 'Commande de telephone', 180.00, 'pending', '2026-10-08', 2),
(1029, 'Commande de materiel informatique', 3200.00, 'delivered', '2026-05-09', 3),
(1030, 'Commande de livres et cahiers', 150.00, 'pending', '2026-06-10', 1);

-- modifier les donnes de les deux tables
-- couriers
update couriers set vehicle_type='car' where name='mariem bahij';
update couriers set description='livreur avec 5 annees d''experience' where id_courier=2 or id_courier=7;
update couriers set description=null where id_courier=7 and name='zakaria jamal';
update couriers set description=null,vehicle_type='motorcycle' where id_courier=2 ;
-- deliveries
update deliveries set amount=270 where id_deliver in (1,5,15);
update deliveries set courier_id=9 where id_deliver between 28 and 30;
-- delete des donnes de les deux tables
-- couriers
delete from couriers where id_courier=5;
-- delete  from couriers where id_courier=9;

-- deliveries
delete  from deliveries where id_deliver=30;
delete  from deliveries where month(delivery_date)=5 and description='Commande de meubles';

