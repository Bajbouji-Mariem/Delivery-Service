# DeliveryFlow – Gestion des livraisons

##  Présentation

**DeliveryFlow** est une application web de gestion des livraisons qui permet de gérer les commandes, suivre leur état et organiser le travail des livreurs.
L'application offre une interface simple et intuitive pour faciliter le suivi des livraisons et la gestion des informations.
<img width="1832" height="931" alt="image" src="https://github.com/user-attachments/assets/ec4dbebc-3776-4d97-a381-e1ff6d25ff4d" />

<img width="1832" height="927" alt="image" src="https://github.com/user-attachments/assets/db1e6400-04e3-431d-ad05-16dc2cb22b67" />

## ✨ Fonctionnalités

- **Gestion des livraisons :** Ajouter et afficher les livraisons.
- **Gestion des livreurs :** Récupérer et afficher les livreurs disponibles.
- **Association des livreurs :** Associer chaque livraison à un livreur.
- **Suivi des statuts :** Distinguer les livraisons en attente (*Pending*) et livrées (*Delivered*).
- **Tableau de bord :** Afficher le nombre total de livraisons, les livraisons en attente et les livraisons terminées.
- **Validation des formulaires :** Vérifier les données saisies et empêcher les références de commande en double.
- **Actualisation dynamique :** Mettre à jour le tableau et les statistiques sans recharger la page.

## 🛠️ Technologies utilisées

- HTML5        : Structure des pages 
- Tailwind CSS : Mise en forme et design 
- JavaScript   : Dynamisme et interactions 
- PHP          : Traitement des données côté serveur 
- MySQL        : Gestion de la base de données 
- PDO          : Connexion à la base de données 
- Fetch API    : Communication entre JavaScript et PHP 
- Docker       : Environnement de base de données 

## 🗄️ Base de données

Le projet utilise une base de données MySQL contenant principalement deux tables :

- **couriers :** Stockage des informations des livreurs.
- **deliveries :** Stockage des informations des livraisons.

Les deux tables sont liées par une clé étrangère `courier_id`.

## Schéma ERD
<img width="966" height="620" alt="image" src="https://github.com/user-attachments/assets/89a285fa-4022-432f-8235-d0ffbdd31502" />


## ⚙️ Installation et lancement

### 1. Cloner le projet

```bash
git clone [https://github.com/Bajbouji-Mariem/Delivery-Service.git](https://github.com/Bajbouji-Mariem/Delivery-Service.git)
```

### 2. Accéder au dossier

```bash
cd Delivery_Manager
```

### Fichiers

| Fichier | Rôle |
|---|---|
| `formulaire.html` | Structure de l'interface |
| `style.css` | Styles de l'application |
| `script.js` | Gestion des interactions et Fetch API |
| `config.php` | Connexion à MySQL |
| `get.php` | Récupération des données |
| `insert.php` | Ajout des livraisons |
| `data.php` | Insertion et manipulation des données |
| `database.php` | Création de la base de données |
| `queries.php` | Recherche et filtrage et statistique|

## 📁 Structure du projet

```text
Delivery_Manager/
├── data.sql
├── database.sql
├── queries.sql
├── Bonus/
│   ├── formulaire.html
│   ├── Requêtes avancées.sql
│   ├── style.css
│   └── script.js
│
├── backend/
│   ├── config.php
│   ├── get.php
│   └── insert.php
├── erd.png
└── README.md
```
### 3. Configurer la base de données

- Démarrer le conteneur MySQL avec Docker.
- Créer la base de données.
- Importer le fichier SQL du projet.
- Configurer les informations de connexion dans `config.php`.

### 4. Lancer le serveur PHP

Depuis le dossier approprié du projet :

```bash
php -S localhost:8000
```

### 5. Accéder à l'application

[Ouvrir le navigateur et accéder à l'adresse locale correspondant au fichier principal du projet.](http://localhost:8000/Bonus/formulaire.html)


## 📊 Interface de l'application

Le tableau de bord permet de consulter les livraisons et leurs informations :

- Référence de commande.
- Description.
- Montant.
- Statut.
- Date de livraison.
- Nom du livreur.

## 🎯 Objectif du projet

Ce projet a pour objectif de mettre en pratique le développement web, la manipulation d'une base de données relationnelle et la communication entre le Front-End et le Back-End.

---

**DeliveryFlow – Simplifier la gestion des livraisons.** 
**Mariem bajbouji**
