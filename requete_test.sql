-- SCRIPT DE TEST - BASE DE DONNÉES TIFOSI

-- 1. But : Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- SQL :
SELECT nom FROM foccacia ORDER BY nom ASC;
-- Résultat attendu : Liste des noms [Americaine, Emmentalac, Gorgonzollac, Hawaienne, Mozaccia, Paysanne, Racclacia, Tradizione].
-- Résultat obtenu : SELECT nom FROM foccacia WHERE (`foccacia`.`nom` = 'Américaine') OR (`foccacia`.`nom` = 'Emmentalac') OR (`foccacia`.`nom` = 'Gorgonzollac') OR (`foccacia`.`nom` = 'Hawaienne') OR (`foccacia`.`nom` = 'Mozaccia') OR (`foccacia`.`nom` = 'Paysanne') OR (`foccacia`.`nom` = 'Raclaccia') OR (`foccacia`.`nom` = 'Tradizione') ORDER BY nom ASC
-- Commentaire : L'ordre "ASC" garantit le tri de A à Z correspond à ce qui est attendu.


-- 2. But : Afficher le nombre total d'ingrédients
-- SQL :
SELECT COUNT(*) AS total_ingredients FROM ingredient;
-- Résultat attendu : Un chiffre entier représentant le nombre de lignes dans la table ingredient soit 25.
-- Résultat obtenu : total_ingredients : 25.
-- Commentaire : Utilisation de la fonction COUNT correspond à ce qui est attendu.


-- 3. But : Afficher le prix moyen des focaccias
-- SQL :
SELECT AVG(prix) AS prix_moyen FROM foccacia;
-- Résultat attendu : Une valeur décimale de 10,37.
-- Résultat obtenu : prix_moyen : 10,375000
-- Commentaire : La fonction AVG calcule la moyenne correspond à ce qui est attendu.


-- 4. But : Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- SQL :
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom;
-- Résultat attendu : Liste à deux colonnes (ex: Coca-Cola | The Coca-Cola Company).
-- Résultat obtenu : boisson	marque	: [Capri-sun | Coca-cola, Coca-cola original | Coca-cola, Coca-cola zéro | Coca-cola, Eau de source | Pepsico, Fanta citron | Coca-cola, Fanta orange | Coca-cola, Lipton Peach |Cristalline, Lipton zéro citron | Cristalline, Monster energy original | Monster, Monster energy ultra | Monster, Pepsi | Cristalline, Pepsi Max Zéro | Cristalline] ;	
-- Commentaire : Jointure interne indispensable entre boisson et marque correspond à ce qui est attendu.


-- 5. But : Afficher la liste des ingrédients pour une Raclaccia
-- SQL :
SELECT i.nom
FROM ingredient i
JOIN comprend c ON i.id_ingredient = c.id_ingredient
JOIN foccacia f ON c.id_foccacia = f.id_foccacia
WHERE f.nom = 'Raclaccia';
-- Résultat attendu : Les ingrédients liés à la Raclaccia (base, raclette,cresson,ail,champignon,parmesan,poivre).
-- Résultat obtenu : [ nom : Ail, Base Tomate, Raclette ]
-- Commentaire : Double jointure via la table de liaison 'comprend'ne correspond pas à ce qui est attendu avec un manquant pour cresson,champignon,parmesan,poivre.


-- 6. But : Afficher le nom et le nombre d'ingrédients pour chaque foccacia
-- SQL :
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM foccacia f
LEFT JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.nom;
-- Résultat attendu : Tableau avec nom de la focaccia et le compte associé : [Américaine :9, Emmentalac: 9, Gorgonzollac :11, Hawaienne :10, Mozaccia:12 ,Paysanne:13 Raclaccia: 9, Tradizione:10]
-- Résultat obtenu : [Américaine :0, Emmentalac: 0, Gorgonzollac :3, Hawaienne :0, Mozaccia:5 ,Paysanne:0 Raclaccia: 3, Tradizione:0].
-- Commentaire : GROUP BY est nécessaire pour utiliser COUNT avec le nom ne correspond pas au résultat à obtenir avec un écart pour [Américaine :9, Emmentalac: 9, Gorgonzollac :8, Hawaienne :10, Mozaccia:7 ,Paysanne:13 Raclaccia: 6, Tradizione:10].


-- 7. But : Afficher le nom de la focaccia qui a le plus d'ingrédients
-- SQL :
SELECT f.nom
FROM foccacia f
JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.id_foccacia
ORDER BY COUNT(c.id_ingredient) DESC
LIMIT 1;
-- Résultat attendu : Le nom de la focaccia la plus garnie : Paysanne.
-- Résultat obtenu : [Mozaccia]
-- Commentaire : Tri décroissant sur le compte et limitation à la première ligne ne correspond pas au résultat à obtenir.


-- 8. But : Afficher la liste des focaccia qui contiennent de l'ail
-- SQL :
SELECT f.nom
FROM foccacia f
JOIN comprend c ON f.id_foccacia = c.id_foccacia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';
-- Résultat attendu : Liste des noms (Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne).
-- Résultat obtenu : [Mozaccia, Raclaccia]
-- Commentaire : Filtrage spécifique sur le nom de l'ingrédient ne correspond pas au résultat à obtenir avec un manquant pour : gorgonzollaccia et paysanne.


-- 9. But : Afficher la liste des ingrédients inutilisés
-- SQL :
SELECT i.nom
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_foccacia IS NULL;
-- Résultat attendu : Ingrédients qui n'apparaissent dans aucune recette.
-- Résultat obtenu : [Ananas, Artichaut, Bacon, Base crème, Chevre, Emmental, Jambon cuit, Oeuf, Oignon, Olive noire, Olive verte, Parmesan, Piment, Poivre, Pomme de terre, Salami, Tomate cerise]
-- Commentaire : Utilisation de LEFT JOIN et test de nullité pour trouver les orphelins ne correspond pas au résultat à obtenir.


-- 10. But : Afficher la liste des focaccia qui n'ont pas de champignons
-- SQL :
SELECT nom 
FROM foccacia 
WHERE id_foccacia NOT IN (
    SELECT c.id_foccacia 
    FROM comprend c 
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient 
    WHERE i.nom LIKE '%champignon%'
);
-- Résultat attendu : Focaccias excluant celles contenant des champignons (Américaine,Paysanne).
-- Résultat obtenu : [nom: Mozaccia, Raclaccia, Emmentalac, Tradizione, Hawaienne, Américaine, Paysanne]
-- Commentaire : Sous-requête d'exclusion (NOT IN) pour garantir qu'aucune ligne liée au champignon n'est conservée, ne correspond pas au résultat à obtenir.

.