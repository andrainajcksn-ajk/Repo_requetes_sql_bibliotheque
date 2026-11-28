-- =========================================================
-- Requête SQL pour la bilbiothèque niveau 1
-- =========================================================

-- 1. Pour les livres de catégorie "Informatique" parues après 2000 du plus ancien au plus récent
SELECT * FROM livre
WHERE id_categorie = 3 AND annee_parution > 2000
ORDER BY annee_parution ASC;

-- 2. Les adhérents dont l'email commence par la lettre m quelle que soit la casse
SELECT * FROM adherent
WHERE LOWER(email) LIKE 'm%';

-- 3. Les emprunts effectués en octobre 2026 triés par date
SELECT * FROM emprunt
WHERE date_emprunt BETWEEN '2026-10-01' AND '2026-10-31'
ORDER BY date_emprunt ASC;