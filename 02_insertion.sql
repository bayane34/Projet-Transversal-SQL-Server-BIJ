USE mediatheque_plus;

-- Insertion des agences

INSERT INTO Agence (id_agence, nom_agence, adresse) VALUES
(1, 'Mediatheque Centrale', 'Montpellier Centre'),
(2, 'Mediatheque Port Marianne', 'Montpellier Port Marianne'),
(3, 'Mediatheque Jean Jaures', 'Castelnau-le-Lez');

-- Insertion des oeuvres

INSERT INTO Oeuvre (id_oeuvre, titre, annee) VALUES
(1, 'Le Petit Prince', 1943),
(2, 'Les Miserables', 1862),
(3, '1984', 1949),
(4, 'Harry Potter a l ecole des sorciers', 1997),
(5, 'L Etranger', 1942),
(6, 'Germinal', 1885),
(7, 'Le Horla', 1887),
(8, 'Les Fleurs du mal', 1857);

-- Insertion des editions

INSERT INTO Edition (id_edition, isbn, annee_edition, id_oeuvre) VALUES
(1, '9782070612758', 2007, 1),
(2, '9782070409228', 2000, 2),
(3, '9782070368228', 1972, 3),
(4, '9782070643028', 2011, 4),
(5, '9782070360024', 1972, 5),
(6, '9782070360017', 1971, 6),
(7, '9782070413119', 2003, 7),
(8, '9782253006329', 2010, 1);

-- Insertion des exemplaires

INSERT INTO Exemplaire (id_exemplaire, code_barres, statut, id_agence, id_edition) VALUES
(1, 'EX001', 'emprunte', 1, 1),
(2, 'EX002', 'disponible', 1, 1),
(3, 'EX003', 'emprunte', 2, 2),
(4, 'EX004', 'disponible', 2, 3),
(5, 'EX005', 'maintenance', 1, 4),
(6, 'EX006', 'disponible', 3, 5),
(7, 'EX007', 'emprunte', 3, 6),
(8, 'EX008', 'disponible', 2, 7),
(9, 'EX009', 'transfert', 1, 3),
(10, 'EX010', 'disponible', 3, 4),
(11, 'EX011', 'disponible', 2, 8),
(12, 'EX012', 'disponible', 1, 2);

-- Insertion des auteurs

INSERT INTO Auteur (id_auteur, nom, prenom) VALUES
(1, 'Saint-Exupery', 'Antoine'),
(2, 'Hugo', 'Victor'),
(3, 'Orwell', 'George'),
(4, 'Rowling', 'J.K.'),
(5, 'Camus', 'Albert'),
(6, 'Zola', 'Emile'),
(7, 'Maupassant', 'Guy'),
(8, 'Baudelaire', 'Charles');

-- Insertion des categories d'oeuvres

INSERT INTO Categorie_oeuvre (id_categorie_oeuvre, nom_categorie) VALUES
(1, 'Roman'),
(2, 'Jeunesse'),
(3, 'Fantastique'),
(4, 'Science-fiction'),
(5, 'Poesie'),
(6, 'Classique');

-- Association des auteurs aux oeuvres

INSERT INTO Ecrire (id_oeuvre, id_auteur) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8);

-- Association des oeuvres aux categories

INSERT INTO Appartenir (id_oeuvre, id_categorie_oeuvre) VALUES
(1, 2),
(1, 6),
(2, 1),
(2, 6),
(3, 1),
(3, 4),
(4, 2),
(4, 3),
(5, 1),
(6, 1),
(6, 6),
(7, 3),
(8, 5),
(8, 6);

-- Insertion des categories d'adherents

INSERT INTO Categorie_Adherent
(id_categorie_ad, nom_categorie_ad, quota_emprunt, duree_pret, max_renouvellement) VALUES
(1, 'Etudiant', 5, 21, 2),
(2, 'Adulte', 4, 14, 1),
(3, 'Jeunesse', 3, 14, 1);

-- Insertion des adherents

INSERT INTO Adherent
(id_adherent, nom, prenom, email, actif, id_categorie_ad) VALUES
(1, 'Bernard', 'Lucas', 'lucas@example.com', TRUE, 1),
(2, 'Martin', 'Emma', 'emma@example.com', TRUE, 1),
(3, 'Diallo', 'Amine', 'amine@example.com', TRUE, 1),
(4, 'Robert', 'Sarah', 'sarah@example.com', TRUE, 2),
(5, 'Petit', 'Thomas', 'thomas@example.com', TRUE, 2),
(6, 'Richard', 'Lea', 'lea@example.com', FALSE, 2),
(7, 'Moreau', 'Hugo', 'hugo@example.com', TRUE, 3),
(8, 'Simon', 'Ines', 'ines@example.com', TRUE, 3);

-- Insertion des employes

INSERT INTO Employe
(id_employe, nom, prenom, fonction, id_agence) VALUES
(1, 'Laurent', 'Julie', 'Responsable', 1),
(2, 'Michel', 'Adam', 'Agent de pret', 1),
(3, 'Garcia', 'Nadia', 'Agent de pret', 2),
(4, 'David', 'Paul', 'Responsable', 2),
(5, 'Roux', 'Sofia', 'Agent de pret', 3),
(6, 'Fournier', 'Louis', 'Responsable', 3);

-- Insertion des emprunts clotures

INSERT INTO Emprunt
(id_emprunt, date_emprunt, date_echeance, date_retour,
id_employe, id_adherent, id_exemplaire) VALUES
(1, '2026-09-01', '2026-09-22', '2026-09-25', 2, 1, 1),
(2, '2026-09-05', '2026-09-26', '2026-09-20', 3, 2, 3),
(3, '2026-09-10', '2026-09-24', '2026-09-24', 3, 4, 4),
(4, '2026-10-01', '2026-10-22', '2026-10-26', 2, 1, 2),
(5, '2026-10-05', '2026-10-19', '2026-10-18', 5, 5, 6),
(6, '2026-10-10', '2026-10-24', '2026-10-28', 5, 7, 10),
(7, '2026-11-01', '2026-11-22', '2026-11-20', 3, 1, 4),
(8, '2026-11-02', '2026-11-23', '2026-11-18', 2, 3, 12),
(9, '2026-11-05', '2026-11-19', '2026-11-22', 5, 7, 6);

-- Insertion des emprunts actifs

INSERT INTO Emprunt
(id_emprunt, date_emprunt, date_echeance, date_retour,
id_employe, id_adherent, id_exemplaire) VALUES
(10, CURDATE() - INTERVAL 25 DAY,
CURDATE() - INTERVAL 4 DAY, NULL, 2, 1, 1),

(11, CURDATE() - INTERVAL 5 DAY,
CURDATE() + INTERVAL 9 DAY, NULL, 3, 4, 3),

(12, CURDATE() - INTERVAL 18 DAY,
CURDATE() - INTERVAL 4 DAY, NULL, 5, 5, 7);

-- Insertion des reservations

INSERT INTO Reservation
(id_reservation, date_reservation, statut, id_adherent, id_oeuvre) VALUES
(1, '2026-11-25 09:00:00', 'en_attente', 2, 1),
(2, '2026-11-25 10:00:00', 'en_attente', 3, 1),
(3, '2026-11-25 10:00:00', 'en_attente', 4, 1),
(4, '2026-11-26 14:00:00', 'en_attente', 5, 2),
(5, '2026-11-24 08:00:00', 'annulee', 7, 1),
(6, '2026-11-10 11:00:00', 'expiree', 8, 2),
(7, '2026-11-20 15:00:00', 'satisfaite', 1, 3);

-- Insertion des transferts

INSERT INTO Transfert
(id_transfert, date_depart, date_arrivee, statut,
id_agence_source, id_agence_destination, id_exemplaire) VALUES
(1, '2026-11-28', NULL, 'en_cours', 1, 2, 9),
(2, '2026-11-01', '2026-11-03', 'termine', 1, 2, 11);

-- Insertion des penalites

INSERT INTO Penalite
(id_penalite, montant, date_penalite, statut, id_emprunt) VALUES
(1, 1.50, '2026-09-25', 'payee', 1),
(2, 2.00, '2026-10-26', 'en_attente', 4),
(3, 2.00, '2026-10-28', 'payee', 6),
(4, 1.50, '2026-11-22', 'en_attente', 9);