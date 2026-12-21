

-- =============================================
-- 1. CLIENTS
-- =============================================

INSERT INTO client (
    nom, prenom, telephone, email, ville, date_permis
)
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


-- =============================================
-- 2. VEHICULES
-- =============================================

INSERT INTO vehicules (
    immatriculation, marque, modele, annee,
    carburant, couleur, prix_jour_centimes, kilometrage
)
VALUES
('48213-A-6', 'Dacia', 'Logan', 2021, 'diesel', 'blanc', 25000, 45200),
('51877-B-6', 'Renault', 'Clio 5', 2022, 'essence', 'gris', 30000, 31800),
('60342-A-6', 'Peugeot', '208', 2023, 'essence', 'rouge', 35000, 18900),
('37129-D-6', 'Hyundai', 'Accent', 2020, 'diesel', 'noir', 28000, 78400),
('55901-B-6', 'Dacia', 'Duster', 2022, 'diesel', 'bleu', 45000, 40150),
('62458-A-6', 'Toyota', 'Corolla Hybride', 2024, 'hybride', 'blanc', 60000, 9600);


-- =============================================
-- 3. RESERVATIONS
-- =============================================

INSERT INTO reservations (
    client_id, vehicule_id, date_debut, date_fin,
    prix_jour_centimes, caution_centimes, statut
)
SELECT
    c.id,
    v.id,
    r.date_debut,
    r.date_fin,
    r.prix_jour_centimes,
    r.caution_centimes,
    r.statut
FROM (
    SELECT '0612345601' AS telephone, '48213-A-6' AS immatriculation, '2026-09-05' AS date_debut, '2026-09-08' AS date_fin, 25000 AS prix_jour_centimes, 200000 AS caution_centimes, 'terminee' AS statut
    UNION ALL SELECT '0656789005', '62458-A-6', '2026-09-10', '2026-09-20', 60000, 500000, 'terminee'
    UNION ALL SELECT '0623456702', '51877-B-6', '2026-09-12', '2026-09-14', 30000, 150000, 'terminee'
    UNION ALL SELECT '0678901207', '55901-B-6', '2026-09-18', '2026-09-25', 45000, 300000, 'terminee'
    UNION ALL SELECT '0634567803', '37129-D-6', '2026-09-28', '2026-10-01', 28000, 0, 'terminee'
    UNION ALL SELECT '0690123409', '60342-A-6', '2026-10-02', '2026-10-12', 35000, 250000, 'terminee'
    UNION ALL SELECT '0612345601', '51877-B-6', '2026-10-10', '2026-10-12', 30000, 150000, 'terminee'
    UNION ALL SELECT '0645678904', '48213-A-6', '2026-10-15', '2026-10-18', 25000, 200000, 'annulee'
    UNION ALL SELECT '0678901207', '62458-A-6', '2026-10-20', '2026-10-23', 60000, 400000, 'terminee'
    UNION ALL SELECT '0667890106', '55901-B-6', '2026-10-28', '2026-11-02', 45000, 300000, 'terminee'
    UNION ALL SELECT '0689012308', '60342-A-6', '2026-11-05', '2026-11-07', 35000, 200000, 'terminee'
    UNION ALL SELECT '0623456702', '37129-D-6', '2026-11-10', '2026-11-15', 28000, 150000, 'terminee'
    UNION ALL SELECT '0678901207', '48213-A-6', '2026-11-14', '2026-11-16', 25000, 200000, 'terminee'
    UNION ALL SELECT '0612345601', '62458-A-6', '2026-11-20', '2026-11-24', 60000, 400000, 'terminee'
    UNION ALL SELECT '0656789005', '55901-B-6', '2026-12-01', '2026-12-05', 45000, 300000, 'annulee'
    UNION ALL SELECT '0634567803', '60342-A-6', '2026-12-10', '2026-12-18', 35000, 200000, 'en_cours'
    UNION ALL SELECT '0645678904', '48213-A-6', '2026-12-12', '2026-12-20', 25000, 200000, 'en_cours'
    UNION ALL SELECT '0667890106', '51877-B-6', '2026-12-19', '2026-12-22', 30000, 150000, 'confirmee'
    UNION ALL SELECT '0690123409', '62458-A-6', '2026-12-23', '2027-01-03', 60000, 500000, 'confirmee'
    UNION ALL SELECT '0689012308', '37129-D-6', '2026-12-26', '2026-12-28', 28000, 150000, 'en_attente'
    UNION ALL SELECT '0678901207', '55901-B-6', '2027-01-05', '2027-01-09', 45000, 300000, 'en_attente'
    UNION ALL SELECT '0623456702', '48213-A-6', '2027-01-15', '2027-01-17', 25000, 200000, 'confirmee'
) AS r
JOIN client c ON c.telephone = r.telephone
JOIN vehicules v ON v.immatriculation = r.immatriculation;


-- =============================================
-- 4. PAIEMENTS
-- Sample data
-- =============================================

INSERT INTO paiements (
    reservation_id, date_paiement, montant_centimes, mode_paiement
)
SELECT
    r.id,
    p.date_paiement,
    p.montant_centimes,
    p.mode_paiement
FROM (
    SELECT 1 AS reservation_num, '2026-09-08' AS date_paiement, 75000 AS montant_centimes, 'especes' AS mode_paiement
    UNION ALL SELECT 2, '2026-09-10', 300000, 'carte'
    UNION ALL SELECT 2, '2026-09-15', 300000, 'virement'
    UNION ALL SELECT 3, '2026-09-14', 60000, 'especes'
    UNION ALL SELECT 4, '2026-09-25', 315000, 'carte'
    UNION ALL SELECT 5, '2026-10-01', 84000, 'especes'
    UNION ALL SELECT 6, '2026-10-12', 350000, 'virement'
    UNION ALL SELECT 7, '2026-10-12', 60000, 'carte'
    UNION ALL SELECT 9, '2026-10-23', 180000, 'especes'
    UNION ALL SELECT 10, '2026-11-02', 225000, 'carte'
    UNION ALL SELECT 11, '2026-11-07', 70000, 'virement'
    UNION ALL SELECT 12, '2026-11-15', 140000, 'especes'
    UNION ALL SELECT 13, '2026-11-16', 50000, 'carte'
    UNION ALL SELECT 14, '2026-11-24', 240000, 'virement'
    UNION ALL SELECT 16, '2026-12-18', 200000, 'carte'
    UNION ALL SELECT 17, '2026-12-20', 150000, 'especes'
    UNION ALL SELECT 18, '2026-12-19', 60000, 'virement'
    UNION ALL SELECT 19, '2026-12-23', 300000, 'carte'
    UNION ALL SELECT 20, '2026-12-26', 90000, 'especes'
    UNION ALL SELECT 21, '2027-01-09', 180000, 'carte'
    UNION ALL SELECT 22, '2027-01-17', 50000, 'virement'
) AS p
JOIN (
    SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS reservation_num
    FROM reservations
) AS r ON r.reservation_num = p.reservation_num;


-- =============================================
-- 5. ENTRETIENS
-- Sample data
-- =============================================

INSERT INTO entretiens (
    vehicule_id, type_entretien, date_prevue,
    date_realisee, cout_centimes, description
)
SELECT
    v.id,
    e.type_entretien,
    e.date_prevue,
    e.date_realisee,
    e.cout_centimes,
    e.description
FROM (
    SELECT '48213-A-6' AS immatriculation, 'Vidange' AS type_entretien, '2026-08-20' AS date_prevue, '2026-08-20' AS date_realisee, 45000 AS cout_centimes, 'Vidange moteur et changement du filtre' AS description
    UNION ALL SELECT '51877-B-6', 'Freins', '2026-09-01', '2026-09-02', 80000, 'Remplacement des plaquettes de frein'
    UNION ALL SELECT '60342-A-6', 'Pneus', '2026-09-15', '2026-09-15', 120000, 'Remplacement de deux pneus'
    UNION ALL SELECT '37129-D-6', 'Revision', '2026-10-01', '2026-10-01', 65000, 'Revision generale'
    UNION ALL SELECT '55901-B-6', 'Batterie', '2026-10-15', '2026-10-16', 90000, 'Remplacement de la batterie'
    UNION ALL SELECT '62458-A-6', 'Vidange', '2026-11-01', '2026-11-01', 50000, 'Vidange et controle general'
    UNION ALL SELECT '48213-A-6', 'Controle technique', '2026-12-15', NULL, 0, 'Controle technique a effectuer'
    UNION ALL SELECT '51877-B-6', 'Pneus', '2027-01-10', NULL, 0, 'Controle et remplacement si necessaire'
) AS e
JOIN vehicules v ON v.immatriculation = e.immatriculation;