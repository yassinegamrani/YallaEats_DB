CREATE DATABASE yalla_eats;
CREATE TYPE typecuisine_enum AS ENUM ('marocaine', 'italienne', 'streetfood', 'healthy' ,'dessert');


CREATE TABLE restaurant (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    pseudo_gerant VARCHAR(40) NOT NULL,
    typecuisine typecuisine_enum,
    ouvert BOOLEAN DEFAULT TRUE,
    date_inscription DATE DEFAULT CURRENT_DATE
);

CREATE TYPE categorie_enum AS ENUM ('tajine', 'couscous', 'pastilla', 'pizza', 'burger', 'salade', 'dessert', 'boisson');


CREATE TABLE plat (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    categorie categorie_enum NOT NULL,
    prix NUMERIC(4,2) CHECK(prix>0),
    temps_preparation INT CHECK (temps_preparation > 0),
    calories INT,
    nombre_commandes INT DEFAULT 0 CHECK(nombre_commandes >= 0 ),
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES restaurant(id) ON DELETE CASCADE
);