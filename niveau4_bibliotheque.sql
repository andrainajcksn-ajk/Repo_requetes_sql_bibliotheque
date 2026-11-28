-- =========================================================
-- Requête SQL pour la bilbiothèque niveau 3
-- =========================================================

-- 14. Les adherents qui ont acutellement plus d'emprunts en cours
SELECT a.nom || ' ' || a.prenom AS adherents, COUNT(em.id_emprunt) AS nb_emprunts_en_cours
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour IS NULL
GROUP BY a.id_adherent
HAVING COUNT(em.id_emprunt) > 1;

-- 15. Pour chaque catégorie : le nombre de livres, le nombre d'exemplaires et le nombre total d'emprunts
SELECT c.libelle,
       COUNT(DISTINCT l.id_livre)      AS nb_livres,
       COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
       COUNT(em.id_emprunt)            AS nb_emprunts
FROM categorie c
LEFT JOIN livre l ON l.id_categorie = c.id_categorie
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY c.id_categorie, c.libelle;