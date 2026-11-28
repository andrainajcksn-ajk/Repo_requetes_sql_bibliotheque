-- =========================================================
-- Requête SQL pour la bilbiothèque niveau 3
-- =========================================================

-- 9. Les auteurs qui ont écrit ou co-écrit au moins deux livres avec leur nombre de livres
SELECT a.nom || ' ' || a.prenom AS auteurs, COUNT(ec.id_livre) AS nb_livres
FROM auteur a
JOIN ecrire ec ON ec.id_auteur = a.id_auteur
GROUP BY a.id_auteur
HAVING COUNT(ec.id_livre) >= 2;

-- 10. Les cinqs livres les plus empruntés tous exemplaires confondus
SELECT l.titre, COUNT(em.id_emprunt) AS nb_emprunts
FROM livre l
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre
ORDER BY nb_emprunts DESC
LIMIT 5;

-- 11. Pour chaque adherent, le nombre d'emprunts rendus après la date prévue, du plus grand au plus petit
SELECT a.nom || ' ' || a.prenom AS adherents, COUNT(em.id_emprunt) AS nb_emprunts_retards
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY a.id_adherent
ORDER BY nb_emprunts_retards DESC;

-- 12. Le nombre de filleuls de chaque parrain
SELECT p.nom || ' ' || p.prenom AS parrains, COUNT(f.id_adherent) AS nb_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent
ORDER BY nb_filleuls DESC;

-- 13. La durée moyenne des emprunts rendus, par catégorie, arrondie à une décimale
SELECT c.libelle AS categorie, ROUND(AVG(em.date_retour - em.date_emprunt), 1) AS duree_moyenne
FROM categorie c
JOIN livre l ON l.id_categorie = c.id_categorie
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
WHERE em.date_retour IS NOT NULL
GROUP BY c.id_categorie;