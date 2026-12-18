Use kari;

INSERT INTO clients
(nom, prenom, telephone, email, ville, date_obtention_permis)
VALUES
('El Amrani', 'Karim', '0612345601', 'karim.elamrani@exemple.ma', 'Nador', '2015-06-12'),
('Benali', 'Sara', '0623456702', 'sara.benali@exemple.ma', 'Nador', '2019-03-04'),
('Ouazzani', 'Mehdi', '0634567803', 'mehdi.ouazzani@exemple.ma', 'Selouane', '2012-11-20'),
('Haddou', 'Nadia', '0645678904', 'nadia.haddou@exemple.ma', 'Nador', '2020-09-15'),
('Martin', 'Julien', '0656789005', 'julien.martin@exemple.fr', 'Lyon', '2010-01-08'),
('Ait Brahim', 'Youssra', '0667890106', 'youssra.aitbrahim@exemple.ma', 'Zaio', '2018-07-30'),
('Tahiri', 'Omar', '0678901207', 'omar.tahiri@exemple.ma', 'Nador', '2016-05-22'),
('Rahmouni', 'Imane', '0689012308', 'imane.rahmouni@exemple.ma', 'Al Hoceima', '2021-02-11'),
('Garcia', 'Lucia', '0690123409', 'lucia.garcia@exemple.es', 'Malaga', '2014-10-03'),
('Bouzid', 'Anas', '0601234510', 'anas.bouzid@exemple.ma', 'Nador', '2022-12-01');

-- Voitures (ids 1 to 6), prices converted from centimes to DH
INSERT INTO voitures
(immatriculation, marque, modele, annee, carburant, couleur, prix_par_jour, kilometrage)
VALUES
('48213-A-6', 'Dacia', 'Logan', 2021, 'Diesel', 'Blanc', 250, 45200),
('51877-B-6', 'Renault', 'Clio 5', 2022, 'Essence', 'Gris', 300, 31800),
('60342-A-6', 'Peugeot', '208', 2023, 'Essence', 'Rouge', 350, 18900),
('37129-D-6', 'Hyundai', 'Accent', 2020, 'Diesel', 'Noir', 280, 78400),
('55901-B-6', 'Dacia', 'Duster', 2022, 'Diesel', 'Bleu', 450, 40150),
('62458-A-6', 'Toyota', 'Corolla Hybride', 2024, 'Hybride', 'Blanc', 600, 9600);

-- Reservations (ids 1 to 22 = R001 to R022)
INSERT INTO reservations
(id_client, id_voiture, date_debut, date_fin, statut)
VALUES
(1, 1, '2026-09-05', '2026-09-08', 'terminee'),
(5, 6, '2026-09-10', '2026-09-20', 'terminee'),
(2, 2, '2026-09-12', '2026-09-14', 'terminee'),
(7, 5, '2026-09-18', '2026-09-25', 'terminee'),
(3, 4, '2026-09-28', '2026-10-01', 'terminee'),
(9, 3, '2026-10-02', '2026-10-12', 'terminee'),
(1, 2, '2026-10-10', '2026-10-12', 'terminee'),
(4, 1, '2026-10-15', '2026-10-18', 'annulee'),
(7, 6, '2026-10-20', '2026-10-23', 'terminee'),
(6, 5, '2026-10-28', '2026-11-02', 'terminee'),
(8, 3, '2026-11-05', '2026-11-07', 'terminee'),
(2, 4, '2026-11-10', '2026-11-15', 'terminee'),
(7, 1, '2026-11-14', '2026-11-16', 'terminee'),
(1, 6, '2026-11-20', '2026-11-24', 'terminee'),
(5, 5, '2026-12-01', '2026-12-05', 'annulee'),
(3, 3, '2026-12-10', '2026-12-18', 'en_cours'),
(4, 1, '2026-12-12', '2026-12-20', 'en_cours'),
(6, 2, '2026-12-19', '2026-12-22', 'confirmee'),
(9, 6, '2026-12-23', '2027-01-03', 'confirmee'),
(8, 4, '2026-12-26', '2026-12-28', 'en_attente'),
(7, 5, '2027-01-05', '2027-01-09', 'en_attente'),
(2, 1, '2027-01-15', '2027-01-17', 'confirmee');

-- Paiements (P001 to P018), amounts converted from centimes to DH
-- P018 was written "400 DH" in the file, so it stays 400
INSERT INTO paiements
(id_reservation, date_paiement, montant, mode)
VALUES
(1, '2026-09-08', 750, 'especes'),
(2, '2026-09-10', 3000, 'carte'),
(2, '2026-09-20', 3000, 'carte'),
(3, '2026-09-14', 600, 'especes'),
(4, '2026-09-25', 3150, 'virement'),
(5, '2026-10-01', 840, 'especes'),
(6, '2026-10-12', 3500, 'carte'),
(7, '2026-10-12', 600, 'especes'),
(9, '2026-10-23', 1800, 'carte'),
(10, '2026-11-02', 2250, 'virement'),
(11, '2026-11-07', 700, 'especes'),
(12, '2026-11-15', 1000, 'especes'),
(13, '2026-11-16', 500, 'especes'),
(14, '2026-11-24', 2400, 'carte'),
(16, '2026-12-10', 1400, 'especes'),
(17, '2026-12-12', 1000, 'especes'),
(19, '2026-12-01', 2000, 'virement'),
(12, '2026-11-30', 400, 'especes');

-- Entretiens (E01 to E09), costs converted from centimes to DH
-- Skipped: E10, an insurance renewal with cost 0, not maintenance
INSERT INTO entretiens
(id_voiture, type, date_prevue, date_realisee, cout)
VALUES
(1, 'Vidange', '2026-09-20', '2026-09-20', 450),
(4, 'Pneus', '2026-10-05', '2026-10-06', 1800),
(6, 'Revision', '2026-10-28', '2026-10-29', 1200),
(5, 'Freins', '2026-11-05', '2026-11-05', 650),
(2, 'Vidange', '2026-11-18', '2026-11-18', 400),
(3, 'Controle technique', '2026-12-28', NULL, 300),
(4, 'Courroie distribution', '2027-01-08', NULL, 2500),
(1, 'Vidange', '2027-01-02', NULL, 450),
(6, 'Revision', '2027-03-15', NULL, 1200);