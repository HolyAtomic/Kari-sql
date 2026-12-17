CREATE TABLE clients (
  id_client int PRIMARY KEY AUTO_INCREMENT,
  nom varchar(100) NOT NULL,
  prenom varchar(100) NOT NULL,
  telephone varchar(10) UNIQUE NOT NULL,
  email varchar(150) UNIQUE,
  ville varchar(100),
  date_obtention_permis date
);

CREATE TABLE voitures (
  id_voiture int PRIMARY KEY AUTO_INCREMENT,
  immatriculation varchar(20) UNIQUE NOT NULL,
  marque varchar(100) NOT NULL,
  modele varchar(100) NOT NULL,
  annee int,
  carburant varchar(50),
  couleur varchar(50),
  prix_par_jour int NOT NULL,
  kilometrage int
);

CREATE TABLE reservations (
  id_reservation int PRIMARY KEY AUTO_INCREMENT,
  id_client int NOT NULL,
  id_voiture int NOT NULL,
  date_debut date NOT NULL,
  date_fin date NOT NULL,
  prix_par_jour_applique int NOT NULL,
  caution int NOT NULL DEFAULT 0,
  statut ENUM ('en_attente', 'confirmee', 'en_cours', 'terminee', 'annulee') NOT NULL DEFAULT 'en_attente',
  date_creation date NOT NULL
);

CREATE TABLE paiements (
  id_paiement int PRIMARY KEY AUTO_INCREMENT,
  id_reservation int NOT NULL,
  date_paiement date NOT NULL,
  montant int NOT NULL,
  mode ENUM ('especes', 'carte', 'virement') NOT NULL
);

CREATE TABLE entretiens (
  id_entretien int PRIMARY KEY AUTO_INCREMENT,
  id_voiture int NOT NULL,
  type varchar(100) NOT NULL,
  date_prevue date NOT NULL,
  date_realisee date,
  cout int NOT NULL
);

ALTER TABLE reservations ADD FOREIGN KEY (id_client) REFERENCES clients (id_client);

ALTER TABLE reservations ADD FOREIGN KEY (id_voiture) REFERENCES voitures (id_voiture);

ALTER TABLE paiements ADD FOREIGN KEY (id_reservation) REFERENCES reservations (id_reservation);

ALTER TABLE entretiens ADD FOREIGN KEY (id_voiture) REFERENCES voitures (id_voiture);

CREATE TABLE paiements_paiements (
  paiements_id_reservation int,
  paiements_mode mode_paiement,
  PRIMARY KEY (paiements_id_reservation, paiements_mode)
);

ALTER TABLE paiements_paiements ADD FOREIGN KEY (paiements_id_reservation) REFERENCES paiements (id_reservation);

ALTER TABLE paiements_paiements ADD FOREIGN KEY (paiements_mode) REFERENCES paiements (mode);

