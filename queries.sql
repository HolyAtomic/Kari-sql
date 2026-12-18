
USE kari;

-- 1. Display all clients
SELECT *
FROM clients;

-- 2. Display cars with their daily rental price
SELECT marque, modele, prix_par_jour
FROM voitures;

-- 3. Display cars that cost more than 300 MAD per day
SELECT *
FROM voitures
WHERE prix_par_jour > 300;

-- 4. Sort cars from the lowest to the highest price
SELECT marque, modele, prix_par_jour
FROM voitures
ORDER BY prix_par_jour ASC;

-- 5. Display reservations with the client name and car details
SELECT clients.nom, clients.prenom,
       voitures.marque, voitures.modele,
       reservations.date_debut, reservations.date_fin,
       reservations.statut
FROM reservations
INNER JOIN clients
    ON reservations.id_client = clients.id_client
INNER JOIN voitures
    ON reservations.id_voiture = voitures.id_voiture;

-- 6. Count reservations for each status
SELECT statut, COUNT(*) AS nombre_reservations
FROM reservations
GROUP BY statut;

-- 7. Display clients who have more than two reservations
SELECT clients.id_client, clients.nom, clients.prenom,
       COUNT(reservations.id_reservation) AS nombre_reservations
FROM clients
INNER JOIN reservations
    ON clients.id_client = reservations.id_client
GROUP BY clients.id_client, clients.nom, clients.prenom
HAVING COUNT(reservations.id_reservation) > 2;

-- 8. Calculate the total amount of payments
SELECT SUM(montant) AS total_paiements
FROM paiements;

-- 9. Display maintenance records that are not completed yet
SELECT voitures.marque, voitures.modele,
       entretiens.type, entretiens.date_prevue, entretiens.cout
FROM entretiens
INNER JOIN voitures
    ON entretiens.id_voiture = voitures.id_voiture
WHERE entretiens.date_realisee IS NULL;

-- 10. Display the three most rented cars
SELECT voitures.marque, voitures.modele,
       COUNT(reservations.id_reservation) AS nombre_reservations
FROM voitures
INNER JOIN reservations
    ON voitures.id_voiture = reservations.id_voiture
WHERE reservations.statut <> 'annulee'
GROUP BY voitures.id_voiture, voitures.marque, voitures.modele
ORDER BY nombre_reservations DESC
LIMIT 3;

-- 11. Display clients who have never made a reservation
SELECT clients.id_client, clients.nom, clients.prenom
FROM clients
LEFT JOIN reservations
    ON clients.id_client = reservations.id_client
WHERE reservations.id_reservation IS NULL;

-- 12. Display payments with their reservation ID
SELECT paiements.id_paiement, paiements.id_reservation,
       paiements.date_paiement, paiements.montant, paiements.mode
FROM paiements
ORDER BY paiements.date_paiement DESC;
