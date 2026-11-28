-- =========================================================
-- Requête SQL pour la bilbiothèque niveau 2
-- =========================================================

-- 4. Pour chaque exemplaire en mauvaise état, son code barre, son titre et sa catégorie
SELECT ex.code_barre, l.titre, c.libelle
FROM exemplaire ex 
JOIN livre l ON l.id_livre = ex.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE ex.etat = 'mauvais';

-- 5. Les livres d'Albert Camus parus avec leur catégorie
SELECT l.titre, c.libelle
FROM livre l
JOIN ecrire ec ON ec.id_livre = l.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE ec.id_auteur = 2;

-- 6. L'historique des emprunts de Lova Rasoanaivo (date d'emprunt, titre et date de retour)
SELECT em.date_emprunt, l.titre, em.date_retour
FROM emprunt em
JOIN exemplaire ex ON ex.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = ex.id_livre
JOIN adherent a ON a.id_adherent = em.id_adherent
WHERE a.nom = 'Rasoanaivo' AND a.prenom = 'Lova';

-- 7. Les filleuls d'Andrianina Rakotomalala
SELECT f.nom || ' ' || f.prenom AS filleul
FROM adherent f
JOIN adherent p ON p.id_adherent = f.id_parrain
WHERE p.nom = 'Rakotomalala' AND p.prenom = 'Andrianina';

-- 8. Les livres qui n'ont jamais été empruntés, par aucun de leurs exemplaires
SELECT DISTINCT l.titre
FROM livre l
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt e ON e.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
HAVING COUNT(e.id_emprunt) = 0;