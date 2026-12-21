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
FOREIGN KEY (client_id) REFERENCES client(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;


ALTER TABLE reservations
ADD CONSTRAINT fk_reservations_vehicules
FOREIGN KEY (vehicule_id) REFERENCES vehicules(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;


ALTER TABLE paiements
ADD CONSTRAINT fk_paiements_reservations
FOREIGN KEY (reservation_id) REFERENCES reservations(id)
ON DELETE CASCADE
ON UPDATE CASCADE;


ALTER TABLE entretiens
ADD CONSTRAINT fk_entretiens_vehicules
FOREIGN KEY (vehicule_id) REFERENCES vehicules(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;


ALTER TABLE reservations
ADD CONSTRAINT chk_reservation_dates
CHECK (date_fin > date_debut);

ALTER TABLE reservations
ADD CONSTRAINT chk_prix_jour_centimes
CHECK (
    prix_jour_centimes >= 20000 
    AND
    prix_jour_centimes <= 80000
);


ALTER TABLE reservations
ADD CONSTRAINT chk_caution_centimes
CHECK(
    caution_centimes >= 0
    and
    caution_centimes <= 500000
);


ALTER TABLE reservations
ADD CONSTRAINT chk_statut
CHECK(
    statut IN(
        'en_attente',
        'confirmee',
        'en_cours',
        'terminee',
        'annulee'
    )
);

ALTER TABLE paiements
ADD CONSTRAINT chk_montant_centimes
CHECK(montant_centimes > 0);

ALTER TABLE paiements
add CONSTRAINT chk_mode_paiement
CHECK(
    mode_paiement IN (
        'especes',
        'carte',
        'virement'
    )
);


ALTER TABLE entretiens
ADD CONSTRAINT chk_cout_centimes
CHECK(cout_centimes >= 0);


ALTER TABLE vehicules
ADD CONSTRAINT chk_vehicule_prix_jour
CHECK(
    prix_jour_centimes >= 20000
    AND prix_jour_centimes <= 80000
);


ALTER TABLE vehicules
ADD CONSTRAINT chk_kilometrage
CHECK(kilometrage >= 0);


ALTER TABLE reservations
ADD CONSTRAINT uq_client_date_debut
UNIQUE (client_id, date_debut);