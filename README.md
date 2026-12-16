# 🍔 Yalla Eats — Base de Données Back-End

![PostgreSQL](https://shields.io)
![Docker](https://shields.io)
![SQL](https://shields.io)

> **Yalla Eats** est une jeune start-up de livraison de repas. Contrairement aux plateformes classiques, l'utilisateur choisit d'abord un **restaurant**, puis compose sa commande parmi sa carte (*Tajine, Pizza, Street food, Healthy, Dessert*).

---

## 📋 Table des matières
1. [Architecture & Modélisation (MLD / ERD)](#-architecture--modélisation-mld--erd)
2. [Structure du projet](#-structure-du-projet)
3. [Installation & Commandes Docker](#-installation--commandes-docker)
4. [Ordre d'exécution des scripts SQL](#-ordre-dexécution-des-scripts-sql)
5. [Bonus : Modélisation N:N (Plusieurs restaurants par plat)](#-bonus--modélisation-nn-plusieurs-restaurants-par-plat)
6. [Captures d'écran](#-captures-décran)

---

## 🗄️ Architecture & Modélisation (MLD / ERD)

### Règles de gestion
* Un **restaurant** propose plusieurs **plats** (`1,N`).
* Un **plat** appartient à un seul **restaurant** (`1,1`).
* Si un restaurant est supprimé, tous ses plats sont supprimés automatiquement (`ON DELETE CASCADE`).

### Schéma relationnel (MLD)

```text
+-----------------------------------+          +------------------------------------+

|            restaurants            |          |               plats                |
+-----------------------------------+          +------------------------------------+

| PK | id               | SERIAL    | 1      N | PK | id                | SERIAL    |
|    | nom              | VARCHAR   |----------+    | nom               | VARCHAR   |
|    | pseudo_gerant    | VARCHAR   |          |    | categorie         | VARCHAR   |
|    | typecuisine      | ENUM      |          |    | prix              | NUMERIC   |
|    | ouvert           | BOOLEAN   |          |    | temps_preparation | INTEGER   |
|    | date_inscription | DATE      |          |    | calories          | INTEGER   |
+-----------------------------------+          |    | nombre_commandes  | INTEGER   |

                                               |    | date_ajout        | DATE      |
                                               | FK | restaurant_id     | INTEGER   |
                                               +------------------------------------+
```

---

## 📁 Structure du projet

```text
yalla-eats-db/
├── docker-compose.yml     # Configuration du conteneur PostgreSQL 16
├── schema.sql             # Création de la base, du type ENUM et des tables
├── seed.sql               # Insertion des données initiales (restaurants & plats)
├── crud.sql               # Opérations INSERT, UPDATE et DELETE sécurisées
├── queries.sql            # Requêtes d'exploration (Niveaux 1 à 5)
├── bonus_jointures.sql    # Requêtes avancées avec JOIN et agrégations
├── assets/                # Dossier contenant les diagrammes ERD et captures
└── README.md              # Documentation du projet
```

---

## 🐳 Installation & Commandes Docker

> ⚠️ **Règle du projet :** Toutes les manipulations doivent être effectuées depuis le terminal avec `psql`. Aucune interface graphique n'est utilisée pour modifier les données.

### 1. Démarrer le conteneur PostgreSQL
```bash
docker compose up -d
```

### 2. Vérifier que le conteneur tourne
```bash
docker ps
```

### 3. Se connecter au terminal `psql`
```bash
docker exec -it postgres psql -U postgres
```
*(Note : remplace `postgres` par le nom exact de ton conteneur ou utilisateur défini dans ton `docker-compose.yml` si différent).*

### 4. Commandes `psql` utiles
* `\l` : Lister toutes les bases de données.
* `\c yalla_eats` : Se connecter à la base `yalla_eats`.
* `\dt` : Afficher les tables de la base actuelle.
* `\d plats` : Afficher la structure et les contraintes de la table `plats`.
* `\q` : Quitter `psql`.

---

## 🚀 Ordre d'exécution des scripts SQL

Pour initialiser ou réinitialiser complètement la base de données sans erreur, exécute les fichiers dans cet ordre précis :

### Étape 1 : Créer la structure (`schema.sql`)
```bash
docker exec -i postgres psql -U postgres < schema.sql
```

### Étape 2 : Peupler la base (`seed.sql`)
```bash
docker exec -i postgres psql -U postgres -d yalla_eats < seed.sql
```

### Étape 3 : Tester les opérations CRUD (`crud.sql`)
```bash
docker exec -i postgres psql -U postgres -d yalla_eats < crud.sql
```

### Étape 4 : Exécuter les requêtes d'analyse (`queries.sql`)
```bash
docker exec -i postgres psql -U postgres -d yalla_eats < queries.sql
```

### Étape 5 : Exécuter les jointures bonus (`bonus_jointures.sql`)
```bash
docker exec -i postgres psql -U postgres -d yalla_eats < bonus_jointures.sql
```

---

## ⭐ Bonus : Modélisation N:N (Plusieurs restaurants par plat)

Dans la version initiale, un plat est lié à un seul restaurant (`1:N`). Si **Yalla Eats** évolue pour qu'un même plat générique (ex: *Pizza Margherita*) puisse être proposé par plusieurs restaurants à des prix différents, la relation devient **Plusieurs-à-Plusieurs (`N:N`)**.

### Explication du modèle
Pour résoudre une relation `N:N` en SQL, on crée une **table d'association** (table pivot) nommée `menu` (ou `restaurant_plat`) qui contient les clés étrangères des deux tables ainsi que les attributs propres à cette association (comme le `prix` spécifique fixé par chaque restaurant).

```text
+---------------+          +--------------------+          +---------------+

|  restaurants  | 1      N |        menu        | N      1 |     plats     |
+---------------+----------+--------------------+----------+---------------+

| PK id         |          | PK, FK restaurant_id|         | PK id         |
|    nom        |          | PK, FK plat_id      |         |    nom        |
|    ...        |          |        prix         |         |    categorie  |
+---------------+          |        disponible   |         +---------------+
                           +--------------------+
```

---

## 📸 Captures d'écran

### 1. Structure des tables (`\d restaurants` et `\d plats`)
![Structure des tables](./assets/describe_tables.png)

### 2. Exécution des requêtes dans le terminal (`psql`)
![Exécution SQL](./assets/queries_output.png)

---

## 👨‍💻 Auteur
Projet réalisé dans le cadre du brief Back-End **Yalla Eats** — Décembre 2026.
```text
YASSINE GAMRANI 
```

