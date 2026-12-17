

--  afficher chaque livraison avec le nom du livreur responsable en utilisant une jointure.
select  c.name,d.description,d.amount,d.status,d.delivery_date from couriers as c inner join deliveries d on c.id_courier = d.courier_id


--  afficher tous les livreurs avec le nombre de livraisons associées, y compris ceux qui n'ont effectué aucune livraison.
    select c.name,count(d.id_deliver) from couriers as c left join deliveries as d on c.id_courier = d.courier_id group by name;


--  identifier les livreurs qui n'ont encore effectué aucune livraison.
select c.name from couriers as c left join deliveries d on c.id_courier = d.courier_id  where d.id_deliver is null;


--  calculer le montant total des livraisons pour chaque livreur.
select  c.name,sum(amount) as tatal_montant from couriers as c inner  join  deliveries d on c.id_courier = d.courier_id group by c.name;
--  calculer le nombre de livraisons effectuées par chaque livreur.
select  c.name,count(d.courier_id) as total_livraisons from couriers as c inner  join  deliveries d on c.id_courier = d.courier_id where d.status='delivered' group by c.name ;
--  identifier les livreurs dont le montant total des livraisons dépasse 5 000 DH.
select  c.name,sum(d.amount) as total_montant from couriers as c inner  join  deliveries d on c.id_courier = d.courier_id  group by c.name having sum(d.amount) >5000;
--  dentifier le mois pendant lequel le montant total des livraisons était le plus élevé.
select month(delivery_date) as month , sum(amount) as total from deliveries group by month(delivery_date) order by sum(amount) desc limit 1;
--  afficher les livraisons dont le montant est supérieur à la moyenne des livraisons.
select * from deliveries where amount > (select avg(amount) from deliveries);
--  comparer le montant total des livraisons entre deux mois différents.
select case
           when sum(case when month(delivery_date) = 1 then amount else 0 end) >
                sum(case when month(delivery_date) = 2 then amount else 0 end) then 'janvier est supérieur'
           when sum(case when month(delivery_date) = 2 then amount else 0 end) >
                sum(case when month(delivery_date) = 1 then amount else 0 end) then 'février est supérieur'
           else 'les deux sont égaux'
           end as comparaison
from deliveries
where month(delivery_date) in (1, 2);

