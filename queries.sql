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