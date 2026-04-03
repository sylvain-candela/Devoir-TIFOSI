-- 1. Création et sélection de la base de données
CREATE DATABASE IF NOT EXISTS tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tifosi;

-- 2. Création de l'utilisateur et attribution des droits
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY '1234';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

-- 3. Création des tables (Ordre respectant les dépendances)

-- Table marque
CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    CONSTRAINT PK_marque PRIMARY KEY (id_marque)
) ENGINE=InnoDB;

-- Table boisson
CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    id_marque INT NOT NULL,
    CONSTRAINT PK_boisson PRIMARY KEY (id_boisson),
    CONSTRAINT FK_boisson_marque FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
) ENGINE=InnoDB;

-- Table client
CREATE TABLE client (
    id_client INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL,
    code_postal INT NOT NULL,
    CONSTRAINT PK_client PRIMARY KEY (id_client),
    CONSTRAINT UK_client_email UNIQUE (email)
) ENGINE=InnoDB;

-- Table ingredient
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    CONSTRAINT PK_ingredient PRIMARY KEY (id_ingredient)
) ENGINE=InnoDB;

-- Table foccacia
CREATE TABLE foccacia (
    id_foccacia INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    CONSTRAINT PK_foccacia PRIMARY KEY (id_foccacia)
) ENGINE=InnoDB;

-- Table menu
CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    CONSTRAINT PK_menu PRIMARY KEY (id_menu)
) ENGINE=InnoDB;

-- 4. Création des tables de liaison (Relations n,n)

-- Table comprend (Lien foccacia <-> ingredient)
CREATE TABLE comprend (
    id_foccacia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL,
    CONSTRAINT PK_comprend PRIMARY KEY (id_foccacia, id_ingredient),
    CONSTRAINT FK_comprend_foccacia FOREIGN KEY (id_foccacia) REFERENCES foccacia(id_foccacia),
    CONSTRAINT FK_comprend_ingredient FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
) ENGINE=InnoDB;

-- Table est_constitué (Lien menu <-> foccacia)
CREATE TABLE est_constitue (
    id_menu INT NOT NULL,
    id_foccacia INT NOT NULL,
    CONSTRAINT PK_est_constitue PRIMARY KEY (id_menu, id_foccacia),
    CONSTRAINT FK_est_constitue_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
    CONSTRAINT FK_est_constitue_foccacia FOREIGN KEY (id_foccacia) REFERENCES foccacia(id_foccacia)
) ENGINE=InnoDB;

-- Table contient (Lien menu <-> boisson)
CREATE TABLE contient (
    id_menu INT NOT NULL,
    id_boisson INT NOT NULL,
    CONSTRAINT PK_contient PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT FK_contient_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
    CONSTRAINT FK_contient_boisson FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
) ENGINE=InnoDB;

-- Table achete (Lien client <-> menu)
CREATE TABLE achete (
    id_client INT NOT NULL,
    id_menu INT NOT NULL,
    date_achat DATE NOT NULL,
    CONSTRAINT PK_achete PRIMARY KEY (id_client, id_menu, date_achat),
    CONSTRAINT FK_achete_client FOREIGN KEY (id_client) REFERENCES client(id_client),
    CONSTRAINT FK_achete_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
) ENGINE=InnoDB;
