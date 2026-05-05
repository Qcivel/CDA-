-- Création de la base
CREATE DATABASE IF NOT EXISTS absence;

USE absence;
 -- Création des tables 
CREATE TABLE IF NOT EXISTS employes(
id_employes INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nom_employes VARCHAR(50) NOT NULL,
prenom_employes VARCHAR(50) NOT NULL,
age_employes INT NOT NULL,
adresse_employes VARCHAR(100) NOT NULL,
telephone_employes VARCHAR(50) NOT NULL,
id_postes INT NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS postes(
id_postes INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nom_poste VARCHAR(50) NOT NULL UNIQUE
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS listes_absences(
id_listes_absences INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
date_debut DATE	NOT NULL,
date_reprise DATE NOT NULL,
id_types_absences INT NOT NULL,
id_employes INT NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS types_absences(
id_types_absences INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nom_types_absences VARCHAR(50) NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS utilisateur(
id_utilisateur INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nom_utilisateur VARCHAR(50) NOT NULL,
login_utilisateur VARCHAR(50) NOT NULL,
mot_de_passe_utilisateur VARCHAR(100) NOT NULL,
id_types_utilisateurs INT NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS types_utilisateurs(
id_types_utilisateurs INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nom_types_types_utilisateurs VARCHAR(50) NOT NULL
)ENGINE=InnoDB;

-- Création des alter tables
ALTER TABLE employes
ADD CONSTRAINT fk_affecter_postes
FOREIGN KEY (id_postes)
REFERENCES postes(id_postes);

ALTER TABLE listes_absences
ADD CONSTRAINT fk_avoir_employes
FOREIGN KEY (id_employes)
REFERENCES employes(id_employes);

ALTER TABLE listes_absences
ADD CONSTRAINT fk_associer_types_absences
FOREIGN KEY (id_types_absences)
REFERENCES types_absences(id_types_absences);

ALTER TABLE utilisateur 
ADD CONSTRAINT fk_lier_types_utilisateurs
FOREIGN KEY (id_types_utilisateurs)
REFERENCES types_utilisateurs(id_types_utilisateurs);

-- Contrainte de validation

ALTER TABLE employes
ADD CONSTRAINT ck_age_min_age_employes
CHECK(age_employes >=18);

ALTER TABLE employes
ADD CONSTRAINT ck_length_min_prenom_employes
CHECK(length(prenom_employes) > 2);

ALTER TABLE employes 
ADD CONSTRAINT ck_length_min_nom_employes
CHECK(length(nom_employes) > 2);

ALTER TABLE employes 
ADD CONSTRAINT ck_length_telephone_employes
CHECK(length(telephone_employes) = 10);

ALTER TABLE utilisateur 
ADD CONSTRAINT ck_mail_login_utilisateur
CHECK(REGEXP_LIKE(login_utilisateur, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'));

ALTER TABLE utilisateur
ADD CONSTRAINT ck_length_max_mot_de_passe_utilisateur
CHECK(length(mot_de_passe_utilisateur) > 8);

ALTER TABLE utilisateur 
ADD CONSTRAINT	ck_content_nbr_min_maj_mot_de_passe_utilisateur
CHECK(REGEXP_LIKE(mot_de_passe_utilisateur, '^[A-Za-z]'));

