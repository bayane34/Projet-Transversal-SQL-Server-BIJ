USE mediatheque_plus;

-- PARTIE D : TRANSACTIONS ET REGLES METIER
-- Règle pénalité : 0,50 € par jour de retard (date_retour > date_echeance)


-- D.1. TEST ROLLBACK : prêt invalide réellement bloqué (0 ligne insérée)
-- Exemple : adhérent inactif (id_adherent = 6) et exemplaire indisponible (id_exemplaire = 5)

SELECT id_adherent, nom, prenom, actif FROM Adherent WHERE id_adherent = 6;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 5;
SELECT COUNT(*) AS nb_emprunts_avant FROM Emprunt;

START TRANSACTION;

SET @id_adherent_ko = 6;
SET @id_exemplaire_ko = 5;
SET @id_employe_ko = 2;

-- L'insertion ne se fait QUE si toutes les règles métier sont vraies
INSERT INTO Emprunt (date_emprunt, date_echeance, date_retour, id_employe, id_adherent, id_exemplaire)
SELECT
    CURDATE(),
    DATE_ADD(CURDATE(), INTERVAL c.duree_pret DAY),
    NULL,
    @id_employe_ko,
    a.id_adherent,
    ex.id_exemplaire
FROM Adherent a
JOIN Categorie_Adherent c ON a.id_categorie_ad = c.id_categorie_ad
JOIN Exemplaire ex ON ex.id_exemplaire = @id_exemplaire_ko
WHERE a.id_adherent = @id_adherent_ko
  AND a.actif = TRUE
  AND ex.statut = 'disponible'
  AND (
      SELECT COUNT(*)
      FROM Emprunt e
      WHERE e.id_adherent = a.id_adherent
        AND e.date_retour IS NULL
  ) < c.quota_emprunt
  AND NOT EXISTS (
      SELECT 1
      FROM Emprunt e
      WHERE e.id_exemplaire = ex.id_exemplaire
        AND e.date_retour IS NULL
  );

SET @emprunt_cree_ko = ROW_COUNT();

-- Le statut de l'exemplaire n'est modifié QUE si l'emprunt a bien été inséré
UPDATE Exemplaire
SET statut = 'emprunte'
WHERE id_exemplaire = @id_exemplaire_ko
  AND @emprunt_cree_ko > 0;

SELECT @emprunt_cree_ko AS lignes_emprunt_inserees;

-- Annulation explicite de la transaction de test
ROLLBACK;

-- Vérification après ROLLBACK : aucune ligne ajoutée, statut inchangé
SELECT COUNT(*) AS nb_emprunts_apres_rollback FROM Emprunt;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 5;


-- D.2. TRANSACTION D'EMPRUNT VALIDE (COMMIT)
-- Exemple : adhérent actif id_adherent = 2, exemplaire disponible id_exemplaire = 2

START TRANSACTION;

SET @id_adherent_ok = 2;
SET @id_exemplaire_ok = 2;
SET @id_employe_ok = 2;

INSERT INTO Emprunt (date_emprunt, date_echeance, date_retour, id_employe, id_adherent, id_exemplaire)
SELECT
    CURDATE(),
    DATE_ADD(CURDATE(), INTERVAL c.duree_pret DAY),
    NULL,
    @id_employe_ok,
    a.id_adherent,
    ex.id_exemplaire
FROM Adherent a
JOIN Categorie_Adherent c ON a.id_categorie_ad = c.id_categorie_ad
JOIN Exemplaire ex ON ex.id_exemplaire = @id_exemplaire_ok
WHERE a.id_adherent = @id_adherent_ok
  AND a.actif = TRUE
  AND ex.statut = 'disponible'
  AND (
      SELECT COUNT(*)
      FROM Emprunt e
      WHERE e.id_adherent = a.id_adherent
        AND e.date_retour IS NULL
  ) < c.quota_emprunt
  AND NOT EXISTS (
      SELECT 1
      FROM Emprunt e
      WHERE e.id_exemplaire = ex.id_exemplaire
        AND e.date_retour IS NULL
  );

SET @emprunt_cree_ok = ROW_COUNT();

-- Mise à jour de l'exemplaire uniquement si l'emprunt a bien été créé
UPDATE Exemplaire
SET statut = 'emprunte'
WHERE id_exemplaire = @id_exemplaire_ok
  AND @emprunt_cree_ok > 0;

-- Validation uniquement si l'emprunt a bien été inséré, sinon ROLLBACK
COMMIT;

-- Vérification après COMMIT du prêt
SELECT * FROM Emprunt WHERE id_exemplaire = 2 AND date_retour IS NULL;
SELECT id_exemplaire, code_barres, statut FROM Exemplaire WHERE id_exemplaire = 2;


-- D.3. TRANSACTION DE RETOUR + PÉNALITÉ (0,50 € / JOUR) + BLOCAGE DOUBLE RETOUR
-- Exemple : emprunt id_emprunt = 12 (si relancé une 2e fois, date_retour IS NOT NULL
-- bloque la clôture et ne touche plus à Exemplaire ni à Penalite)

START TRANSACTION;

SET @id_emprunt_retour = 12;
SET @date_retour_jour = CURDATE();
SET @statut_apres_retour = 'disponible'; -- ou 'maintenance'

-- 1. Clôture uniquement si l'emprunt existe et n'a pas encore été retourné
UPDATE Emprunt
SET date_retour = @date_retour_jour
WHERE id_emprunt = @id_emprunt_retour
  AND date_retour IS NULL;

SET @retour_valide = ROW_COUNT();

-- 2. Mise à jour du statut de l'exemplaire uniquement si le retour vient d'être traité
UPDATE Exemplaire ex
JOIN Emprunt e ON e.id_exemplaire = ex.id_exemplaire
SET ex.statut = @statut_apres_retour
WHERE e.id_emprunt = @id_emprunt_retour
  AND @retour_valide > 0;

-- 3. Création de la pénalité uniquement si le retour vient d'être traité,
-- qu'il y a du retard (> 0 jour) et qu'aucune pénalité n'existe déjà
INSERT INTO Penalite (montant, date_penalite, statut, id_emprunt)
SELECT
    ROUND(DATEDIFF(e.date_retour, e.date_echeance) * 0.50, 2),
    @date_retour_jour,
    'en_attente',
    e.id_emprunt
FROM Emprunt e
WHERE e.id_emprunt = @id_emprunt_retour
  AND @retour_valide > 0
  AND e.date_retour IS NOT NULL
  AND e.date_retour > e.date_echeance
  AND NOT EXISTS (
      SELECT 1
      FROM Penalite p
      WHERE p.id_emprunt = e.id_emprunt
  );

SELECT @retour_valide AS retour_traite_1_si_ok_0_si_deja_fait;

COMMIT;

-- Vérification après COMMIT du retour
SELECT id_emprunt, date_emprunt, date_echeance, date_retour, id_exemplaire
FROM Emprunt WHERE id_emprunt = 12;

SELECT id_exemplaire, code_barres, statut
FROM Exemplaire WHERE id_exemplaire = 7;

SELECT id_penalite, montant, date_penalite, statut, id_emprunt
FROM Penalite WHERE id_emprunt = 12;