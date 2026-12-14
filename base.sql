CREATE DATABASE livraison;
USE tournees;

CREATE TABLE livreurs (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL 
);

CREATE TABLE motos (
    id int PRIMARY KEY AUTO_INCREMENT,
    libele TEXT NOT NULL
);

CREATE TABLE endroit(
    id int PRIMARY KEY AUTO_INCREMENT,
    nom TEXT NOT NULL
);

CREATE TABLE tournees (
    id int PRIMARY KEY AUTO_INCREMENT,
    id_motos int,
    id_livreurs int,
    id_endroit_aller int,
    zone_tournees int,
    date_tournees DATE NOT NULL,
    recette NUMBER NOT NULL,
    carburant NUMBER NOT NULL,
    trajet NUMBER NOT NULL 
);

ALTER TABLE tournees CONSTRAINT fk_tournees_motos (id_motos) REFERENCES motos(id);
ALTER TABLE tournees CONSTRAINT fk_tournees_livreurs (id_livreurs) REFERENCES livreurs(id);
ALTER TABLE tournees CONSTRAINT fk_tournees_aller (id_endroit_aller) REFERENCES endroit(id);
ALTER TABLE tournees CONSTRAINT fk_tournees_retour (zone_tournees) REFERENCES endroit(id);

CREATE TABLE panne (
    id int PRIMARY KEY AUTO_INCREMENT,
    id_motos int ,
    date_debut DATE,
    date_fin DATE
);
ALTER TABLE panne CONSTRAINT fk_panne_motos (id_motos) REFERENCES motos(id);
