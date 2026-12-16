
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



-- calculer le montant total des livraisons.
select sum(amount) from deliveries;
-- calculer le montant total des livraisons effectuées.
select sum(amount) from deliveries where status='delivered';
-- calculer le montant total des livraisons en attente.
select sum(amount) from deliveries where status='pending';
-- calculer le nombre total de livraisons.
select  count(*) from deliveries;
-- calculer le montant moyen des livraisons.
select  avg(amount) from deliveries;
-- identifier la livraison ayant le montant le plus élevé.
select * from  deliveries where amount=(select max(amount) from deliveries) limit 1;
-- identifier la livraison ayant le montant le moins élevé.
select * from  deliveries where amount=(select min(amount) from deliveries) limit 1;
--  calculer le montant total des livraisons effectuées pendant un mois précis.
select  avg(amount) from deliveries where month(delivery_date)=1;
-- calculer le nombre total de livraisons effectuées pendant un mois précis.
select month(delivery_date) as month, count(*) from deliveries where month(delivery_date)=1 group by month;


