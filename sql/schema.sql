CREATE DATABASE IF NOT EXISTS kraya;
USE kraya;

CREATE TABLE IF NOT EXISTS client(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100),
    ville VARCHAR(50) NOT NULL,
    date_permis DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS vehicules(
    id INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque VARCHAR(20) NOT NULL,
    modele VARCHAR(50) NOT NULL,
    annee YEAR NOT NULL,
    carburant VARCHAR(20) NOT NULL,
    couleur VARCHAR(30) NOT NULL,
    prix_jour_centimes INT NOT NULL,
    kilometrage INT NOT NULL
);

CREATE TABLE IF NOT EXISTS reservations(
    id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT NOT NULL,
    vehicule_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    prix_jour_centimes INT NOT NULL,
    caution_centimes INT NOT NULL,
    statut VARCHAR(20) NOT NULL,
    date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS paiements(
    id INT PRIMARY KEY AUTO_INCREMENT,
    reservation_id INT NOT NULL,
    date_paiement DATE NOT NULL,
    montant_centimes INT NOT NULL,
    mode_paiement VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS entretiens(
    id INT PRIMARY KEY AUTO_INCREMENT,
    vehicule_id INT NOT NULL,
    type_entretien VARCHAR(100) NOT NULL,
    date_prevue DATE NOT NULL,
    date_realisee DATE,
    cout_centimes INT NOT NULL,
    description VARCHAR(255)
);

ALTER TABLE reservations
ADD CONSTRAINT fk_reservations_client
FOREIGN KEY (client_id) REFERENCES client(id);


ALTER TABLE reservations
ADD CONSTRAINT fk_reservations_vehicules
FOREIGN KEY (vehicule_id) REFERENCES vehicules(id);


ALTER TABLE paiements
ADD CONSTRAINT fk_paiements_reservations
FOREIGN KEY (reservation_id) REFERENCES reservations(id);


ALTER TABLE entretiens
ADD CONSTRAINT fk_entretiens_vehicules
FOREIGN KEY (vehicule_id) REFERENCES vehicules(id);
