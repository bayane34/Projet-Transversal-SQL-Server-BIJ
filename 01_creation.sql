DROP DATABASE IF EXISTS mediatheque_plus;
CREATE DATABASE IF NOT EXISTS mediatheque_plus;
USE mediatheque_plus;

-- Création des tables

CREATE TABLE Agence(
   id_agence INT AUTO_INCREMENT,
   nom_agence VARCHAR(100) NOT NULL,
   adresse VARCHAR(200) NOT NULL,
   PRIMARY KEY(id_agence)
);

CREATE TABLE Oeuvre(
   id_oeuvre INT AUTO_INCREMENT,
   titre VARCHAR(200) NOT NULL,
   annee INT,
   PRIMARY KEY(id_oeuvre)
);

CREATE TABLE Edition(
   id_edition INT AUTO_INCREMENT,
   isbn VARCHAR(50),
   annee_edition INT NOT NULL,
   id_oeuvre INT NOT NULL,
   PRIMARY KEY(id_edition),
   FOREIGN KEY(id_oeuvre) REFERENCES Oeuvre(id_oeuvre)
);

CREATE TABLE Exemplaire(
   id_exemplaire INT AUTO_INCREMENT,
   code_barres VARCHAR(50) NOT NULL UNIQUE,
   statut VARCHAR(50) NOT NULL DEFAULT 'disponible',
   id_agence INT NOT NULL,
   id_edition INT NOT NULL,
   PRIMARY KEY(id_exemplaire),
   FOREIGN KEY(id_agence) REFERENCES Agence(id_agence),
   FOREIGN KEY(id_edition) REFERENCES Edition(id_edition),
   CHECK(statut IN ('disponible', 'emprunte', 'maintenance', 'transfert'))
);

CREATE TABLE Auteur(
   id_auteur INT AUTO_INCREMENT,
   nom VARCHAR(50) NOT NULL,
   prenom VARCHAR(50),
   PRIMARY KEY(id_auteur)
);

CREATE TABLE Categorie_oeuvre(
   id_categorie_oeuvre INT AUTO_INCREMENT,
   nom_categorie VARCHAR(50) NOT NULL UNIQUE,
   PRIMARY KEY(id_categorie_oeuvre)
);

CREATE TABLE Categorie_Adherent(
   id_categorie_ad INT AUTO_INCREMENT,
   nom_categorie_ad VARCHAR(50) NOT NULL UNIQUE,
   quota_emprunt INT NOT NULL,
   duree_pret INT NOT NULL,
   max_renouvellement INT NOT NULL DEFAULT 0,
   PRIMARY KEY(id_categorie_ad),
   CHECK(quota_emprunt > 0),
   CHECK(duree_pret > 0),
   CHECK(max_renouvellement >= 0)
);

CREATE TABLE Adherent(
   id_adherent INT AUTO_INCREMENT,
   nom VARCHAR(50) NOT NULL,
   prenom VARCHAR(50) NOT NULL,
   email VARCHAR(100) NOT NULL UNIQUE,
   actif BOOLEAN NOT NULL DEFAULT TRUE,
   id_categorie_ad INT NOT NULL,
   PRIMARY KEY(id_adherent),
   FOREIGN KEY(id_categorie_ad) REFERENCES Categorie_Adherent(id_categorie_ad),
   CHECK(actif IN (0, 1))
);

CREATE TABLE Employe(
   id_employe INT AUTO_INCREMENT,
   nom VARCHAR(50) NOT NULL,
   prenom VARCHAR(50) NOT NULL,
   fonction VARCHAR(50) NOT NULL,
   id_agence INT,
   PRIMARY KEY(id_employe),
   FOREIGN KEY(id_agence) REFERENCES Agence(id_agence)
);

CREATE TABLE Emprunt(
   id_emprunt INT AUTO_INCREMENT,
   date_emprunt DATE NOT NULL,
   date_echeance DATE NOT NULL,
   date_retour DATE,
   id_employe INT NOT NULL,
   id_adherent INT NOT NULL,
   id_exemplaire INT NOT NULL,
   PRIMARY KEY(id_emprunt),
   FOREIGN KEY(id_employe) REFERENCES Employe(id_employe),
   FOREIGN KEY(id_adherent) REFERENCES Adherent(id_adherent),
   FOREIGN KEY(id_exemplaire) REFERENCES Exemplaire(id_exemplaire),
   CHECK(date_echeance >= date_emprunt),
   CHECK(date_retour IS NULL OR date_retour >= date_emprunt)
);

CREATE TABLE Reservation(
   id_reservation INT AUTO_INCREMENT,
   date_reservation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
   statut VARCHAR(50) NOT NULL DEFAULT 'en_attente',
   id_adherent INT NOT NULL,
   id_oeuvre INT NOT NULL,
   PRIMARY KEY(id_reservation),
   FOREIGN KEY(id_adherent) REFERENCES Adherent(id_adherent),
   FOREIGN KEY(id_oeuvre) REFERENCES Oeuvre(id_oeuvre),
   CHECK(statut IN ('en_attente', 'satisfaite', 'annulee', 'expiree'))
);

CREATE TABLE Transfert(
   id_transfert INT AUTO_INCREMENT,
   date_depart DATE,
   date_arrivee DATE,
   statut VARCHAR(50) NOT NULL,
   id_agence_source INT NOT NULL,
   id_agence_destination INT NOT NULL,
   id_exemplaire INT NOT NULL,
   PRIMARY KEY(id_transfert),
   FOREIGN KEY(id_agence_source) REFERENCES Agence(id_agence),
   FOREIGN KEY(id_agence_destination) REFERENCES Agence(id_agence),
   FOREIGN KEY(id_exemplaire) REFERENCES Exemplaire(id_exemplaire),
   CHECK(id_agence_source <> id_agence_destination),
   CHECK(date_arrivee IS NULL OR 
         (date_depart IS NOT NULL AND date_arrivee >= date_depart)),
   CHECK(statut IN ('en_attente', 'en_cours', 'termine', 'annule'))
);

CREATE TABLE Penalite(
   id_penalite INT AUTO_INCREMENT,
   montant DECIMAL(10,2) NOT NULL,
   date_penalite DATE NOT NULL,
   statut VARCHAR(50) NOT NULL DEFAULT 'en_attente',
   id_emprunt INT NOT NULL,
   PRIMARY KEY(id_penalite),
   UNIQUE(id_emprunt),
   FOREIGN KEY(id_emprunt) REFERENCES Emprunt(id_emprunt),
   CHECK(montant >= 0),
   CHECK(statut IN ('en_attente', 'payee', 'annulee'))
);

CREATE TABLE Ecrire(
   id_oeuvre INT,
   id_auteur INT,
   PRIMARY KEY(id_oeuvre, id_auteur),
   FOREIGN KEY(id_oeuvre) REFERENCES Oeuvre(id_oeuvre),
   FOREIGN KEY(id_auteur) REFERENCES Auteur(id_auteur)
);

CREATE TABLE Appartenir(
   id_oeuvre INT,
   id_categorie_oeuvre INT,
   PRIMARY KEY(id_oeuvre, id_categorie_oeuvre),
   FOREIGN KEY(id_oeuvre) REFERENCES Oeuvre(id_oeuvre),
   FOREIGN KEY(id_categorie_oeuvre) REFERENCES Categorie_oeuvre(id_categorie_oeuvre)
);

-- Création des index

CREATE INDEX idx_exemplaire_statut
ON Exemplaire(statut);

CREATE INDEX idx_emprunt_date
ON Emprunt(date_emprunt);

CREATE INDEX idx_emprunt_retard
ON Emprunt(date_retour, date_echeance);

CREATE INDEX idx_emprunt_adherent
ON Emprunt(id_adherent, date_retour);

CREATE INDEX idx_reservation_file
ON Reservation(id_oeuvre, statut, date_reservation);

-- Vérification des tables

SHOW TABLES;