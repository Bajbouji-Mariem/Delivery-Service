
--  afficher toutes les livraisons enregistrées.
select  * from deliveries;
--  afficher uniquement les livraisons en attente
select * from deliveries where status='pending';
--  afficher uniquement les livraisons effectuées.
select * from deliveries where status='delivered';
-- rechercher les livraisons dont le montant dépasse 500 DH.
select * from deliveries where amount> 500;
-- afficher les livraisons effectuées entre deux dates.
select * from deliveries where delivery_date between '2026-01-01' and '2026-06-01' order by delivery_date asc ;
-- rechercher les livraisons associées à un livreur précis.
select * from couriers as c inner join deliveries d on c.id_courier = d.courier_id where c.id_courier=1;
-- rechercher les livraisons dont la description contient un mot précis.
select * from deliveries where description like '%livres';
-- afficher les livraisons triées par date ou par montant.
select * from  deliveries order by delivery_date asc;
select * from  deliveries order by amount desc;
-- afficher les 5 livraisons ayant les montants les plus élevés.
select * from  deliveries order by amount desc limit 5;
-- afficher les 10 dernières livraisons enregistrées
select * from  deliveries order by delivery_date desc limit 10;
