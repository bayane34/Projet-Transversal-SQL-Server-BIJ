
# Médiathèque+

## 1. Présentation du projet

Médiathèque+ est un projet de conception, d'administration et de sécurisation d'une base de données sous MySQL, réalisé dans le cadre de notre deuxième année à l'EPSI Montpellier.

L'objectif est de gérer un réseau de médiathèques comprenant plusieurs agences, des œuvres, des éditions, des exemplaires, des adhérents, des emprunts, des réservations, des transferts et des pénalités.

## 2. Membres du groupe

- Bayane KOUISS
- Imane HNIBIZA
- Jordy RAHANTANIRINA

## 3. Technologies utilisées

- Looping : réalisation du MCD et du MLD.
- MySQL 8.0.46 : gestion de la base de données.
- Visual Studio Code : rédaction et exécution des scripts SQL.
- MySQL Workbench : administration et tests.
- PowerShell : sauvegarde et restauration.

## 4. Installation et ordre d'exécution

Les scripts doivent être exécutés dans l'ordre suivant :

1. `01_creation.sql` : création de la base, des tables, des contraintes et des index.
2. `02_insertion.sql` : insertion des données de test.
3. `03_requetes.sql` : exécution des dix requêtes SQL.
4. `04_transactions.sql` : tests des opérations de prêt, de retour et des transactions.
5. `05_securite.sql` : création des comptes utilisateurs et attribution des droits.
6. Restaurer le fichier `sauvegarde_mediatheque_plus.sql` dans une base distincte nommée `mediatheque_plus_restore`.
7. `06_verification_restauration.sql` : vérification des données et du fonctionnement de la base restaurée.

**Attention :** le script de création supprime la base existante avant de la recréer. Il doit être utilisé uniquement dans un environnement de test.

## 5. Règles métier

- Un adhérent doit être actif pour effectuer un emprunt.
- Le quota et la durée de prêt dépendent de sa catégorie.
- Seul un exemplaire disponible peut être emprunté.
- Un exemplaire ne peut pas avoir plusieurs emprunts actifs simultanément.
- Une pénalité de 0,50 € est appliquée par jour de retard.
- Un emprunt ne peut être associé qu'à une seule pénalité.
- Les réservations sont traitées par ordre chronologique.
- Les réservations annulées ou expirées ne bloquent pas la file d'attente.

## 6. Sécurité et comptes de test

Quatre profils utilisateurs ont été définis afin de respecter le principe du moindre privilège :

| Compte | Droits principaux |
|---|---|
| admin_tech | Administration de la base |
| resp_agence | Consultation, insertion et modification |
| agent_pret | Gestion des prêts, retours, réservations et pénalités |
| analyste_bd | Consultation de la vue statistique |

Les droits sont attribués et retirés à l'aide des commandes GRANT et REVOKE.

Les mots de passe utilisés doivent être réservés à l'environnement de test. Aucun mot de passe personnel ne doit être utilisé.

## 7. Sauvegarde et restauration

La sauvegarde a été réalisée avec mysqldump dans le fichier `sauvegarde_mediatheque_plus.sql`.

Elle a ensuite été restaurée dans une base distincte nommée `mediatheque_plus_restore` afin de ne pas modifier la base de travail.

Le script `06_verification_restauration.sql` permet de vérifier :

- La présence des tables et des vues avec SHOW FULL TABLES.
- Le nombre d'enregistrements dans les principales tables.
- Le fonctionnement d'une requête métier concernant les emprunts en retard et les pénalités indicatives.

Ce script contient uniquement des commandes de consultation et ne modifie aucune donnée.

## 8. Tests réalisés

- Vérification de la création des 15 tables.
- Vérification des données insérées.
- Exécution des dix requêtes SQL.
- Vérification des contraintes d'intégrité.
- Validation et annulation de transactions avec COMMIT et ROLLBACK.
- Vérification des accès autorisés et refusés.
- Sauvegarde et restauration de la base de données.
- Vérification du fonctionnement de la base restaurée.

Les résultats des tests et les captures d'écran sont disponibles dans le compte rendu du projet.

## 9. Hypothèses et limites

- Les données utilisées sont fictives.
- Les pénalités sont calculées selon un tarif fixe de 0,50 € par jour.
- L'attribution automatique des réservations n'est pas implémentée.
- La gestion avancée des accès simultanés n'est pas approfondie.
- Les statistiques des emprunts reposent sur l'agence de rattachement de l'employé.
- Les résultats utilisant la date actuelle peuvent évoluer selon la date d'exécution des scripts.
