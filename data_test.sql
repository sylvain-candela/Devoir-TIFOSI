--script permettant l'insertion des données de test

INSERT INTO focaccia (id_focaccia, nom_focaccia, prix) VALUES
(1, 'Mozaccia', 9.80),
(2, 'Gorgonzollac', 10.80),
(3, 'Raclaccia', 8.90),
(4, 'Emmentalac', 9.80),
(5, 'Tradizione', 8.90),
(6, 'Hawaienne', 11.20),
(7, 'Américaine', 10.80),
(8, 'Paysanne', 12.80);

INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES
-- 1. Mozaccia
(1, 5, 200), -- Base Tomate
(1, 25, 50),  -- Mozarella
(1, 9, 20),   -- Cresson
(1, 14, 80),  -- Jambon fumé
(1, 1, 2),    -- Ail
(1, 3, 20),   -- Artichaut
(1, 7, 40),   -- Champignon
(1, 19, 50),  -- Parmesan
(1, 21, 1),   -- Poivre
(1, 17, 20),  -- Olive noire

-- 2. Gorgonzollac
(2, 5, 200), -- Base Tomate
(2, 12, 50),  -- Gorgonzola
(2, 9, 20),   -- Cresson
(2, 1, 2),    -- Ail
(2, 7, 40),   -- Champignon
(2, 19, 50),  -- Parmesan
(2, 21, 1),   -- Poivre
(2, 17, 20),  -- Olive noire

-- 3. Raclaccia
(3, 5, 200), -- Base Tomate
(3, 23, 50),  -- Raclette
(3, 9, 20),   -- Cresson
(3, 1, 2),    -- Ail
(3, 7, 40),   -- Champignon
(3, 19, 50),  -- Parmesan
(3, 21, 1),   -- Poivre

-- 4. Emmentalac
(4, 6, 200), -- Base Crème
(4, 11, 50),  -- Emmental
(4, 9, 20),   -- Cresson
(4, 7, 40),   -- Champignon
(4, 19, 50),  -- Parmesan
(4, 21, 1),   -- Poivre
(4, 16, 20),  -- Oignon

-- 5. Tradizione
(5, 5, 200), -- Base Tomate
(5, 25, 50),  -- Mozarella
(5, 9, 20),   -- Cresson
(5, 13, 80),  -- Jambon cuit
(5, 7, 80),   -- Champignon
(5, 19, 50),  -- Parmesan
(5, 21, 1),   -- Poivre
(5, 17, 10),  -- Olive noire
(5, 18, 10),  -- Olive verte

-- 6. Hawaienne
(6, 5, 200), -- Base Tomate
(6, 25, 50),  -- Mozarella
(6, 9, 20),   -- Cresson
(6, 4, 80),   -- Bacon
(6, 2, 40),   -- Ananas
(6, 20, 2),   -- Piment
(6, 19, 50),  -- Parmesan
(6, 21, 1),   -- Poivre
(6, 17, 20),  -- Olive noire

-- 7. Américaine
(7, 5, 200), -- Base Tomate
(7, 25, 50),  -- Mozarella
(7, 9, 20),   -- Cresson
(7, 4, 80),   -- Bacon
(7, 22, 40),  -- Pomme de terre
(7, 19, 50),  -- Parmesan
(7, 21, 1),   -- Poivre
(7, 17, 20),  -- Olive noire

-- 8. Paysanne
(8, 6, 200), -- Base Crème
(8, 8, 50),   -- Chèvre
(8, 9, 20),   -- Cresson
(8, 22, 80),  -- Pomme de terre
(8, 14, 80),  -- Jambon fumé
(8, 1, 2),    -- Ail
(8, 3, 20),   -- Artichaut
(8, 7, 40),   -- Champignon
(8, 19, 50),  -- Parmesan
(8, 21, 1),   -- Poivre
(8, 17, 20),  -- Olive noire
(8, 15, 50);  -- Oeuf

INSERT INTO ingredient (id_ingredient, nom_ingredient) VALUES
(1, 'Ail'), (2, 'Ananas'), (3, 'Artichaut'), (4, 'Bacon'),
(5, 'Base Tomate'), (6, 'Base Crème'), (7, 'Champignon'),
(8, 'Chèvre'), (9, 'Cresson'), (11, 'Emmental'),
(12, 'Gorgonzola'), (13, 'Jambon cuit'), (14, 'Jambon fumé'),
(15, 'Oeuf'), (16, 'Oignon'), (17, 'Olive noire'),
(18, 'Olive verte'), (19, 'Parmesan'), (20, 'Piment'),
(21, 'Poivre'), (22, 'Pomme de terre'), (23, 'Raclette'),
(24, 'Salami'), (25, 'Mozarella');

INSERT INTO marque (id_marque, nom_marque) VALUES
(1, 'Coca-cola'),
(2, 'Cristalline'),
(3, 'Monster'),
(4, 'Pepsico');

INSERT INTO achete (id_client, id_menu, jour) VALUES
(1, 1, '2024-05-20'), 
(2, 2, '2024-05-20'), 
(3, 3, '2024-05-21'), 
(4, 1, '2024-05-21'), 
(1, 3, '2024-05-22'), 
(2, 1, '2024-05-22');

INSERT INTO client (id_client, nom, email, code_postal) VALUES
(1, 'Dupont', 'jean.dupont@email.com', 75001),
(2, 'Lefebvre', 'm.lefebvre@email.com', 06000),
(3, 'Martin', 'lucas.martin@email.com', 33000),
(4, 'Bernard', 'chloe.b@email.com', 69000);

INSERT INTO menu (id_menu, nom, prix) VALUES
(1, 'Menu Solo', 15.50),      -- 1 Focaccia + 1 Boisson
(2, 'Menu Duo', 28.00),       -- 2 Focaccias + 2 Boissons
(3, 'Menu Découverte', 40.00); -- 4 Focaccias + 4 Boissons

INSERT INTO est_constitue (id_menu, id_foccacia) VALUES
-- Le Menu Solo propose la Mozaccia
(1, 1), 

-- Le Menu Duo propose la Gorgonzollac et la Raclaccia
(2, 2),
(2, 3),

-- Le Menu Découverte propose un large choix
(3, 4),
(3, 5),
(3, 7),
(3, 8);

INSERT INTO contient (id_menu, id_boisson) VALUES
-- Boissons pour le Menu Solo
(1, 1),  -- Coca-cola zéro
(1, 2),  -- Coca-cola original
(1, 12), -- Eau de source

-- Boissons pour le Menu Duo
(2, 3),  -- Fanta citron
(2, 8),  -- Lipton zéro citron
(2, 9),  -- Lipton Peach

-- Boissons pour le Menu Découverte
(3, 10), -- Monster energy ultra
(3, 11), -- Monster energy original
(3, 5),  -- Capri-sun
(3, 7);  -- Pepsi Max Zéro