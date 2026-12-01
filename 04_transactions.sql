USE mediatheque_plus;

-- PARTIE D : TRANSACTIONS ET REGLES METIER
-- Règle pénalité : 0,50 € par jour de retard (date_retour > date_echeance)

-- D.1. DEMONSTRATION D'UN ROLLBACK OBSERVABLE (Prêt refusé / échec contrôle)
-- Exemple : tentative de prêt pour un adhérent inactif (id_adherent = 6)
-- ou sur un exemplaire indisponible (id_exemplaire = 5, statut = 'maintenance')

-- État avant transaction
SELECT id_adherent, nom, prenom, actif FROM Adherent WHERE id_adherent = 6;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 5;
SELECT COUNT(*) AS nb_emprunts_avant FROM Emprunt;

START TRANSACTION;

-- Contrôle 1 : vérifier que l'adhérent est actif (ici actif = 0 -> invalide)
SELECT actif INTO @adherent_actif
FROM Adherent
WHERE id_adherent = 6;

-- Contrôle 2 : vérifier que l'exemplaire est 'disponible' (ici 'maintenance' -> invalide)
SELECT statut INTO @statut_ex
FROM Exemplaire
WHERE id_exemplaire = 5;

-- Tentative d'insertion qui viole la règle métier (on annule avec ROLLBACK)
INSERT INTO Emprunt (date_emprunt, date_echeance, date_retour, id_employe, id_adherent, id_exemplaire)
VALUES (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL, 2, 6, 5);

UPDATE Exemplaire
SET statut = 'emprunte'
WHERE id_exemplaire = 5;

-- Comme les contrôles ont échoué (@adherent_actif = 0 ou @statut_ex <> 'disponible'),
-- on annule toutes les modifications de la transaction :
ROLLBACK;

-- Vérification après ROLLBACK : aucune ligne ajoutée, statut inchangé
SELECT COUNT(*) AS nb_emprunts_apres_rollback FROM Emprunt;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 5;

-- D.2. TRANSACTION D'EMPRUNT VALIDE (COMMIT)
-- Exemple : adhérent actif id_adherent = 2 (Emma Martin, Etudiant : quota 5, durée 21j)
-- sur l'exemplaire disponible id_exemplaire = 2 (EX002), enregistré par employé 2

START TRANSACTION;

-- 1. Récupération des infos adhérent (actif, quota, durée de prêt)
SELECT a.actif, c.quota_emprunt, c.duree_pret
INTO @actif, @quota, @duree
FROM Adherent a
JOIN Categorie_Adherent c ON a.id_categorie_ad = c.id_categorie_ad
WHERE a.id_adherent = 2;

-- 2. Nombre d'emprunts actifs (date_retour IS NULL) de l'adhérent
SELECT COUNT(*)
INTO @nb_actifs
FROM Emprunt
WHERE id_adherent = 2 AND date_retour IS NULL;

-- 3. Statut de l'exemplaire et absence d'emprunt actif sur cet exemplaire
SELECT statut INTO @statut_exemplaire
FROM Exemplaire
WHERE id_exemplaire = 2;

SELECT COUNT(*)
INTO @pret_actif_ex
FROM Emprunt
WHERE id_exemplaire = 2 AND date_retour IS NULL;

-- Les conditions métier sont validées :
-- @actif = 1, @nb_actifs < @quota, @statut_exemplaire = 'disponible', @pret_actif_ex = 0

INSERT INTO Emprunt (date_emprunt, date_echeance, date_retour, id_employe, id_adherent, id_exemplaire)
VALUES (
    CURDATE(),
    DATE_ADD(CURDATE(), INTERVAL @duree DAY),
    NULL,
    2,
    2,
    2
);

UPDATE Exemplaire
SET statut = 'emprunte'
WHERE id_exemplaire = 2;

COMMIT;

-- Vérification après COMMIT du prêt
SELECT * FROM Emprunt WHERE id_exemplaire = 2 AND date_retour IS NULL;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 2;

-- D.3. TRANSACTION DE RETOUR AVEC GESTION DE PENALITE (0,50 € / JOUR)
-- Exemple : retour de l'emprunt actif id_emprunt = 12 (exemplaire 7, échéance passée)

START TRANSACTION;

-- 1. Lecture de l'emprunt actif (vérifie qu'il existe et n'est pas déjà clôturé)
SELECT id_exemplaire, date_echeance, date_retour
INTO @id_ex_retour, @echeance, @retour_existant
FROM Emprunt
WHERE id_emprunt = 12
FOR UPDATE;

-- On fixe la date de retour (ici CURDATE()) et on calcule les jours de retard
SET @date_retour_jour = CURDATE();
SET @jours_retard = GREATEST(0, DATEDIFF(@date_retour_jour, @echeance));
SET @montant_penalite = ROUND(@jours_retard * 0.50, 2);

-- 2. Clôture de l'emprunt (uniquement si non déjà clôturé)
UPDATE Emprunt
SET date_retour = @date_retour_jour
WHERE id_emprunt = 12
  AND date_retour IS NULL;

-- 3. Mise à jour du statut de l'exemplaire (ici 'disponible')
UPDATE Exemplaire
SET statut = 'disponible'
WHERE id_exemplaire = @id_ex_retour;

-- 4. Insertion d'une pénalité si retard > 0 et qu'aucune pénalité n'existe déjà pour cet emprunt
INSERT INTO Penalite (montant, date_penalite, statut, id_emprunt)
SELECT @montant_penalite, @date_retour_jour, 'en_attente', 12
FROM DUAL
WHERE @jours_retard > 0
  AND NOT EXISTS (
      SELECT 1 FROM Penalite WHERE id_emprunt = 12
  );

COMMIT;

-- Vérification après COMMIT du retour
SELECT id_emprunt, date_emprunt, date_echeance, date_retour, id_exemplaire
FROM Emprunt WHERE id_emprunt = 12;

SELECT id_exemplaire, code_barres, statut
FROM Exemplaire WHERE id_exemplaire = 7;

SELECT id_penalite, montant, date_penalite, statut, id_emprunt
FROM Penalite WHERE id_emprunt = 12;