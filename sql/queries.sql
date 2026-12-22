-- =============================================
-- KRAYA DATABASE
-- BUSINESS QUERIES
-- =============================================


-- =============================================
-- 1. Find unfinished maintenance
-- Difficulty: Easy
-- =============================================

SELECT
    vehicules.immatriculation,
    entretiens.type_entretien,
    entretiens.date_prevue,
    entretiens.cout_centimes
FROM entretiens
JOIN vehicules
    ON entretiens.vehicule_id = vehicules.id
WHERE entretiens.date_realisee IS NULL;


-- =============================================
-- 2. Display upcoming reservations
-- Difficulty: Easy
-- =============================================

SELECT
    id,
    client_id,
    vehicule_id,
    date_debut,
    date_fin,
    statut
FROM reservations
WHERE date_debut > CURRENT_DATE
AND statut IN ('confirmee', 'en_attente');


-- =============================================
-- 3. Display clients and their vehicles
-- Difficulty: Easy
-- =============================================

SELECT
    client.nom,
    client.prenom,
    vehicules.marque,
    vehicules.modele
FROM client
LEFT JOIN reservations
    ON client.id = reservations.client_id
LEFT JOIN vehicules
    ON reservations.vehicule_id = vehicules.id;


-- =============================================
-- 4. Display all reservations with client and vehicle details
-- Difficulty: Medium
-- =============================================

SELECT
    reservations.id AS reservation_id,
    client.nom,
    client.prenom,
    vehicules.marque,
    vehicules.modele,
    reservations.date_debut,
    reservations.date_fin,
    reservations.statut
FROM reservations
JOIN client
    ON reservations.client_id = client.id
JOIN vehicules
    ON reservations.vehicule_id = vehicules.id;


-- =============================================
-- 5. Find clients who never made a reservation
-- Difficulty: Medium
-- =============================================

SELECT
    client.id,
    client.nom,
    client.prenom,
    client.telephone
FROM client
LEFT JOIN reservations
    ON client.id = reservations.client_id
WHERE reservations.id IS NULL;


-- =============================================
-- 6. Count reservations per client
-- Difficulty: Medium
-- =============================================

SELECT
    client.id,
    client.nom,
    client.prenom,
    COUNT(reservations.id) AS total_reservations
FROM client
LEFT JOIN reservations
    ON client.id = reservations.client_id
GROUP BY
    client.id,
    client.nom,
    client.prenom
ORDER BY total_reservations DESC;


-- =============================================
-- 7. Find the most rented vehicles
-- Difficulty: Medium
-- =============================================

SELECT
    vehicules.id,
    vehicules.marque,
    vehicules.modele,
    COUNT(reservations.id) AS total_reservations
FROM vehicules
LEFT JOIN reservations
    ON vehicules.id = reservations.vehicule_id
GROUP BY
    vehicules.id,
    vehicules.marque,
    vehicules.modele
ORDER BY total_reservations DESC;


-- =============================================
-- 8. Calculate total payments per reservation
-- Difficulty: Hard
-- =============================================

SELECT
    reservations.id AS reservation_id,
    COALESCE(SUM(paiements.montant_centimes), 0) AS total_paid_centimes
FROM reservations
LEFT JOIN paiements
    ON reservations.id = paiements.reservation_id
GROUP BY reservations.id;


-- =============================================
-- 9. Calculate maintenance costs per vehicle
-- Difficulty: Hard
-- =============================================

SELECT
    vehicules.id,
    vehicules.immatriculation,
    vehicules.marque,
    vehicules.modele,
    COALESCE(SUM(entretiens.cout_centimes), 0) AS total_maintenance_cost
FROM vehicules
LEFT JOIN entretiens
    ON vehicules.id = entretiens.vehicule_id
GROUP BY
    vehicules.id,
    vehicules.immatriculation,
    vehicules.marque,
    vehicules.modele;


-- =============================================
-- 10. Calculate monthly revenue
-- Difficulty: Hard
-- =============================================

SELECT
    YEAR(date_paiement) AS annee,
    MONTH(date_paiement) AS mois,
    SUM(montant_centimes) AS chiffre_affaires_centimes
FROM paiements
GROUP BY
    YEAR(date_paiement),
    MONTH(date_paiement)
ORDER BY
    annee,
    mois;