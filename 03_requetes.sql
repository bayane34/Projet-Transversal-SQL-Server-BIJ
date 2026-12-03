USE mediatheque_plus;

-- Q1 : Adhérents ayant plus d'emprunts
-- que la moyenne de leur catégorie

WITH NbEmprunts AS (
    SELECT a.id_adherent, a.nom, a.prenom,
           a.id_categorie_ad,
           COUNT(e.id_emprunt) AS nb_emprunts
    FROM Adherent a
    LEFT JOIN Emprunt e
        ON a.id_adherent = e.id_adherent
    GROUP BY a.id_adherent, a.nom, a.prenom,
             a.id_categorie_ad
)
SELECT n.nom, n.prenom, c.nom_categorie_ad,
       n.nb_emprunts,
       ROUND((
           SELECT AVG(n2.nb_emprunts)
           FROM NbEmprunts n2
           WHERE n2.id_categorie_ad = n.id_categorie_ad
       ), 2) AS moyenne_categorie
FROM NbEmprunts n
JOIN Categorie_Adherent c
    ON n.id_categorie_ad = c.id_categorie_ad
WHERE n.nb_emprunts > (
    SELECT AVG(n2.nb_emprunts)
    FROM NbEmprunts n2
    WHERE n2.id_categorie_ad = n.id_categorie_ad
);

-- Q2 : Oeuvres jamais empruntees

SELECT o.id_oeuvre, o.titre,
       COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
       CASE
           WHEN COUNT(DISTINCT ex.id_exemplaire) = 0
               THEN 'Sans exemplaire'
           ELSE 'Exemplaires jamais empruntes'
       END AS situation
FROM Oeuvre o
LEFT JOIN Edition ed
    ON o.id_oeuvre = ed.id_oeuvre
LEFT JOIN Exemplaire ex
    ON ed.id_edition = ex.id_edition
LEFT JOIN Emprunt e
    ON ex.id_exemplaire = e.id_exemplaire
GROUP BY o.id_oeuvre, o.titre
HAVING COUNT(e.id_emprunt) = 0;

-- Q3 : Emprunts en retard

SELECT a.nom, a.prenom, o.titre, e.date_echeance, DATEDIFF(CURDATE(), e.date_echeance) AS jours_retard, DATEDIFF(CURDATE(), e.date_echeance) * 0.50 AS penalite_indicative
FROM Emprunt e
JOIN Adherent a
    ON e.id_adherent = a.id_adherent
JOIN Exemplaire ex
    ON e.id_exemplaire = ex.id_exemplaire
JOIN Edition ed
    ON ex.id_edition = ed.id_edition
JOIN Oeuvre o
    ON ed.id_oeuvre = o.id_oeuvre
WHERE e.date_retour IS NULL
    AND e.date_echeance < CURDATE()
ORDER BY jours_retard DESC;

-- Q4 : Activite des agences sur une periode

SELECT a.nom_agence, COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires, COUNT(DISTINCT e.id_emprunt) AS nb_emprunts
FROM Agence a
LEFT JOIN Exemplaire ex
    ON a.id_agence = ex.id_agence
LEFT JOIN Employe emp
    ON a.id_agence = emp.id_agence
LEFT JOIN Emprunt e
    ON emp.id_employe = e.id_employe
    AND e.date_emprunt BETWEEN '2026-09-01' AND '2026-11-30'
GROUP BY a.id_agence, a.nom_agence
ORDER BY nb_emprunts DESC;

-- Q5 : Classement des oeuvres par nombre d'emprunts

SELECT o.titre,
       COUNT(e.id_emprunt) AS nb_emprunts,
       COUNT(DISTINCT a.id_adherent) AS nb_lecteurs,
       RANK() OVER (
           ORDER BY COUNT(e.id_emprunt) DESC
       ) AS classement
FROM Oeuvre o
LEFT JOIN Edition ed
    ON o.id_oeuvre = ed.id_oeuvre
LEFT JOIN Exemplaire ex
    ON ed.id_edition = ex.id_edition
LEFT JOIN Emprunt e
    ON ex.id_exemplaire = e.id_exemplaire
LEFT JOIN Adherent a
    ON e.id_adherent = a.id_adherent
GROUP BY o.id_oeuvre, o.titre
ORDER BY classement, o.titre;

-- Q6 : File d'attente des reservations

SELECT o.titre, a.nom, a.prenom, r.date_reservation,
       -- Donner une position a chaque reservation
       ROW_NUMBER() OVER (PARTITION BY r.id_oeuvre
       ORDER BY r.date_reservation, r.id_reservation) AS position_file,

       -- Compter les exemplaires disponibles
       (SELECT COUNT(*)
        FROM Exemplaire ex
        JOIN Edition ed
            ON ex.id_edition = ed.id_edition
        WHERE ed.id_oeuvre = o.id_oeuvre
        AND ex.statut = 'disponible') AS disponibles

FROM Reservation r
JOIN Adherent a
    ON r.id_adherent = a.id_adherent
JOIN Oeuvre o
    ON r.id_oeuvre = o.id_oeuvre
WHERE r.statut = 'en_attente'
ORDER BY o.titre, position_file;

-- Q7 : Evolution mensuelle des emprunts

-- Compter les emprunts par mois
WITH EmpruntsMensuels AS (
    SELECT DATE_FORMAT(date_emprunt, '%Y-%m') AS mois, COUNT(*) AS total
    FROM Emprunt
    GROUP BY DATE_FORMAT(date_emprunt, '%Y-%m')
)

-- Afficher le mois actuel et le mois precedent
SELECT mois, total,
       LAG(total) OVER (ORDER BY mois) AS precedent
FROM EmpruntsMensuels
ORDER BY mois;


-- Q8 : Adherents ayant au moins deux retours en retard

SELECT a.nom, a.prenom,
       COUNT(e.id_emprunt) AS retards,
       COUNT(DISTINCT o.id_oeuvre) AS nb_oeuvres
FROM Adherent a
JOIN Emprunt e
    ON a.id_adherent = e.id_adherent
JOIN Exemplaire ex
    ON e.id_exemplaire = ex.id_exemplaire
JOIN Edition ed
    ON ex.id_edition = ed.id_edition
JOIN Oeuvre o
    ON ed.id_oeuvre = o.id_oeuvre
WHERE e.date_retour > e.date_echeance
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(e.id_emprunt) >= 2;

-- Q9 : Detection des incoherences de statut

SELECT ex.id_exemplaire, ex.code_barres, o.titre, ex.statut, COUNT(e.id_emprunt) AS nb_prets_actifs
FROM Exemplaire ex
JOIN Edition ed
    ON ex.id_edition = ed.id_edition
JOIN Oeuvre o
    ON ed.id_oeuvre = o.id_oeuvre
LEFT JOIN Emprunt e
    ON ex.id_exemplaire = e.id_exemplaire
    AND e.date_retour IS NULL
GROUP BY ex.id_exemplaire, ex.code_barres,
         o.titre, ex.statut
HAVING
    (ex.statut = 'emprunte' AND COUNT(e.id_emprunt) = 0)
    OR
    (ex.statut <> 'emprunte' AND COUNT(e.id_emprunt) > 0)
    OR
    COUNT(e.id_emprunt) > 1;

-- Q10 : Tableau de bord par agence

SELECT a.nom_agence,
       -- Compter les exemplaires
       (SELECT COUNT(*)
        FROM Exemplaire ex
        WHERE ex.id_agence = a.id_agence) AS exemplaires,
       -- Compter les exemplaires disponibles
       (SELECT COUNT(*)
        FROM Exemplaire ex
        WHERE ex.id_agence = a.id_agence
        AND ex.statut = 'disponible') AS disponibles,
       -- Compter les emprunts
       (SELECT COUNT(*)
        FROM Emprunt e
        JOIN Employe emp
            ON e.id_employe = emp.id_employe
        WHERE emp.id_agence = a.id_agence) AS emprunts

FROM Agence a;