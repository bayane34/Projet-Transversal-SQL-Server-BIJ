USE mediatheque_plus;

-- PARTIE E : ADMINISTRATION ET SECURITE
-- Profils : administrateur technique, responsable d'agence,
--           agent de pret, analyste

-- 1. Nettoyage si relance du script
DROP VIEW IF EXISTS v_stats_analyste;
DROP USER IF EXISTS 'admin_tech'@'localhost';
DROP USER IF EXISTS 'resp_agence'@'localhost';
DROP USER IF EXISTS 'agent_pret'@'localhost';
DROP USER IF EXISTS 'analyste_bd'@'localhost';

-- 2. Création des 4 profils (mots de passe génériques de test)
CREATE USER 'admin_tech'@'localhost' IDENTIFIED BY 'ChangeMe_Admin_2026!';
CREATE USER 'resp_agence'@'localhost' IDENTIFIED BY 'ChangeMe_Resp_2026!';
CREATE USER 'agent_pret'@'localhost' IDENTIFIED BY 'ChangeMe_Agent_2026!';
CREATE USER 'analyste_bd'@'localhost' IDENTIFIED BY 'ChangeMe_Analyste_2026!';

-- 3. Création de la vue analytique (lecture contrôlée sans données sensibles/d'écriture)
CREATE VIEW v_stats_analyste AS
SELECT
    ag.id_agence,
    ag.nom_agence,
    COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
    COUNT(DISTINCT emp.id_emprunt) AS nb_emprunts,
    COALESCE(SUM(p.montant), 0.00) AS total_penalites
FROM Agence ag
LEFT JOIN Exemplaire ex ON ag.id_agence = ex.id_agence
LEFT JOIN Emprunt emp ON ex.id_exemplaire = emp.id_exemplaire
LEFT JOIN Penalite p ON emp.id_emprunt = p.id_emprunt
GROUP BY ag.id_agence, ag.nom_agence;

-- 4. Attribution des droits (moindre privilège)

-- Administrateur technique : administration complète de la base mediatheque_plus
GRANT ALL PRIVILEGES ON mediatheque_plus.* TO 'admin_tech'@'localhost';

-- Responsable d'agence : lecture et gestion opérationnelle courante (hors DROP/ALTER/ADMIN)
GRANT SELECT, INSERT, UPDATE ON mediatheque_plus.* TO 'resp_agence'@'localhost';

-- Agent de prêt : uniquement les opérations liées aux prêts, retours, réservations et consultation utile
GRANT SELECT, INSERT, UPDATE ON mediatheque_plus.Emprunt TO 'agent_pret'@'localhost';
GRANT SELECT, UPDATE ON mediatheque_plus.Exemplaire TO 'agent_pret'@'localhost';
GRANT SELECT, INSERT, UPDATE ON mediatheque_plus.Penalite TO 'agent_pret'@'localhost';
GRANT SELECT ON mediatheque_plus.Adherent TO 'agent_pret'@'localhost';
GRANT SELECT ON mediatheque_plus.Categorie_Adherent TO 'agent_pret'@'localhost';
GRANT SELECT ON mediatheque_plus.Edition TO 'agent_pret'@'localhost';
GRANT SELECT ON mediatheque_plus.Oeuvre TO 'agent_pret'@'localhost';
GRANT SELECT ON mediatheque_plus.Employe TO 'agent_pret'@'localhost';
GRANT SELECT, UPDATE ON mediatheque_plus.Reservation TO 'agent_pret'@'localhost';

-- Analyste : accès en lecture seule uniquement via la vue analytique
GRANT SELECT ON mediatheque_plus.v_stats_analyste TO 'analyste_bd'@'localhost';

-- 5. Exemple de révocation de droit (REVOKE)
GRANT DELETE ON mediatheque_plus.Penalite TO 'agent_pret'@'localhost';
REVOKE DELETE ON mediatheque_plus.Penalite FROM 'agent_pret'@'localhost';

FLUSH PRIVILEGES;

-- Vérification des privilèges attribués
SHOW GRANTS FOR 'admin_tech'@'localhost';
SHOW GRANTS FOR 'resp_agence'@'localhost';
SHOW GRANTS FOR 'agent_pret'@'localhost';
SHOW GRANTS FOR 'analyste_bd'@'localhost';