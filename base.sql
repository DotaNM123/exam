CREATE DATABASE livraison;
USE livraison;

CREATE TABLE conducteur (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL 
);

CREATE TABLE moto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    libele TEXT NOT NULL
);

CREATE TABLE endroit(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);

CREATE TABLE livraison (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_moto INTEGER,
    id_conducteur INTEGER,
    id_endroit_aller INTEGER,
    id_endroit_retour INTEGER,
    date_livraison DATE NOT NULL,
    recette REAL NOT NULL,
    carburant REAL NOT NULL,
    trajet REAL NOT NULL 
);

ALTER TABLE livraison CONSTRAINT fk_livraison_moto (id_moto) REFERENCES moto(id);
ALTER TABLE livraison CONSTRAINT fk_livraison_conducteur (id_conducteur) REFERENCES conducteur(id);
ALTER TABLE livraison CONSTRAINT fk_livraison_aller (id_endroit_aller) REFERENCES endroit(id);
ALTER TABLE livraison CONSTRAINT fk_livraison_retour (id_endroit_retour) REFERENCES endroit(id);

CREATE TABLE panne (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_moto INTEGER ,
    date_debut DATE,
    date_fin DATE
);
ALTER TABLE panne CONSTRAINT fk_panne_moto (id_moto) REFERENCES moto(id);
