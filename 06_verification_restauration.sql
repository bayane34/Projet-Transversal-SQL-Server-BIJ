USE mediatheque_plus_restore;

-- Verification des tables et des vues
SHOW FULL TABLES;

-- Verification du nombre d'enregistrements
SELECT 'Agence' AS table_nom, COUNT(*) AS nombre FROM Agence
UNION ALL
SELECT 'Oeuvre', COUNT(*) FROM Oeuvre
UNION ALL
SELECT 'Exemplaire', COUNT(*) FROM Exemplaire
UNION ALL
SELECT 'Adherent', COUNT(*) FROM Adherent
UNION ALL
SELECT 'Emprunt', COUNT(*) FROM Emprunt
UNION ALL
SELECT 'Penalite', COUNT(*) FROM Penalite;

-- Verification des emprunts en retard
SELECT a.nom, a.prenom, o.titre,
       e.date_echeance,
       DATEDIFF(CURDATE(), e.date_echeance) AS jours_retard,
       DATEDIFF(CURDATE(), e.date_echeance) * 0.50 AS penalite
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
  AND e.date_echeance < CURDATE();