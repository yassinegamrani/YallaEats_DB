-- /////THE FIRST PART FOR READE.
-- this query for select all the 
SELECT * FROM plat ;


-- this query for  select all pame and the pice 
SELECT nom , prix FROM plat;


-- the same here to select the name and her type but now in restaurant 
SELECT nom , typecuisine FROM restaurant ;


-- this one for do not deplucate 2time just show the categorie one time
SELECT DISTINCT categorie FROM plat;


--///// THE SECOND PART FOR FILTRER
-- this query for filter just categorie desser
SELECT * FROM plat WHERE categorie = 'dessert';

-- ithis fir display plat with restaurant id is 2
SELECT * FROM plat WHERE restaurant_id = 2;


-- this query for list just temps preparation when she is >45 min.
SELECT * FROM plat WHERE temps_preparation >45;


-- this query its for show  just pice between 30 and  80
SELECT * FROM plat WHERE prix BETWEEN 30 AND 80;


-- this for show plat name who includs poulet 
SELECT * FROM plat WHERE nom ILIKE '%poulet%' ;


--this for  show just plat who has in categorie ('tajine', 'couscous','pastilla')
SELECT * FROM plat WHERE categorie IN ('tajine', 'couscous','pastilla');



-- this quiry its for select ratstaurant who have on type cuisine healthy and not ouvert
SELECT * FROM restaurant WHERE  ouvert = FALSE AND typecuisine = 'healthy' ;


-- //// the part level tree for trier and limits
-- this query for trier par date from the recent one to the old
SELECT * FROM plat  ORDER BY  date_ajout DESC;



-- ce query ces pour seclectioner just les 5 premier acheter plat 
SELECT  * FROM plat ORDER BY nombre_commandes DESC LIMIT 5  ;


-- this for select the 5 plat moins chere 
SELECT  * FROM plat ORDER BY prix LIMIT 5 ;


-- this query for trier with categorie and name
SELECT * FROM plat ORDER BY categorie , nom;


-- this query for select the 10 last plats with date of adding
SELECT * FROM plat ORDER BY  date_ajout DESC LIMIT 10;



-- la partie de calcule:
-- query de compter nombre totale de plat
SELECT COUNT(*) FROM plat ;


-- query c'est de la moiyene avec de decimale
SELECT ROUND(AVG(prix),2) FROM plat ;


-- cette query de afficher le prix maximale et prix minimale 
SELECT MIN(prix) FROM plat ;
SELECT MAX(prix) FROM plat ;


-- cette query c'est pour calculer la somme 
SELECT SUM(PRIX) FROM plat;




-- cette query pour calculer la somme de nombre de commandes
SELECT SUM(nombre_commandes) AS totale_commandes FROM plat;



-- cette query c'est pour calculer le temps total de préparation en heures.
SELECT SUM(temps_preparation) * INTERVAL '1 minute' FROM plat ;


-- cette query c'est pour calculer le coun de plat dans le restaurant 1
SELECT COUNT(nom) FROM plat WHERE restaurant_id = 1 ;



