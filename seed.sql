INSERT INTO restaurant (nom, pseudo_gerant, typecuisine, ouvert)
VALUES
('Dar Tajine', 'Ahmed', 'marocaine', TRUE),
('Pizza House', 'Youssef', 'italienne', TRUE),
('Burger City', 'Omar', 'streetfood', FALSE),
('Healthy Food', 'Sara', 'healthy', TRUE),
('Sweet Corner', 'Salma', 'dessert', TRUE);


INSERT INTO plat (nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id)
VALUES
('Tajine poulet', 'tajine', 65, 40, 650, 12, '2026-01-10', 1),
('Tajine viande', 'tajine', 85, 50, 800, 8, '2026-01-15', 1),
('Tajine legumes', 'tajine', 50, 35, 450, 5, '2026-02-05', 1),
('Couscous poulet', 'couscous', 70, 60, 750, 15, '2026-02-12', 1),
('Couscous viande', 'couscous', 90, 65, 900, 10, '2026-03-01', 1),
('Pastilla poulet', 'pastilla', 55, 30, 500, 7, '2026-03-10', 1),
('Pastilla fruits de mer', 'pastilla', 95, 40, 700, 4, '2026-04-02', 1),
('Pizza Margherita', 'pizza', 60, 25, 600, 20, '2026-01-20', 2),
('Pizza 4 fromages', 'pizza', 80, 30, 850, 14, '2026-02-18', 2),
('Pizza vegetarienne', 'pizza', 65, 25, 550, 9, '2026-03-15', 2),
('Burger classique', 'burger', 45, 20, 500, 18, '2026-01-25', 3),
('Burger cheese', 'burger', 55, 25, 650, 11, '2026-02-22', 3),
('Burger chicken', 'burger', 50, 20, 580, 6, '2026-04-10', 3),
('Salade Cesar', 'salade', 40, 15, 350, 13, '2026-03-20', 4),
('Salade marocaine', 'salade', 30, 10, 250, 16, '2026-04-05', 4),
('Tiramisu', 'dessert', 35, 15, 400, 10, '2026-01-12', 5),
('Cheesecake', 'dessert', 40, 20, 450, 8, '2026-02-14', 5),
('Jus orange', 'boisson', 15, 5, 120, 25, '2026-03-25', 2),
('Eau minerale', 'boisson', 10, 1, 0, 30, '2026-04-15', 4),
('Soda', 'boisson', 12, 2, 140, 22, '2026-05-05', 3);



UPDATE restaurant SET nom = 'MacDonalds' , typecuisine = 'marocaine' WHERE id = 1;
UPDATE restaurant SET nom = 'Domino pizza' , typecuisine = 'italienne' WHERE id = 2;
UPDATE restaurant SET nom = 'KFC' , typecuisine = 'streetfood' WHERE id = 3;
UPDATE restaurant SET nom = 'Healthy Food' , typecuisine = 'healthy' WHERE id = 4;
UPDATE restaurant SET nom = 'Starbucs' , typecuisine = 'dessert' WHERE id = 5;
