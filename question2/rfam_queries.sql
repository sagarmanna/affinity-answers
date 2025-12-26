-- a) Count of Acacia types
SELECT COUNT(*) 
FROM taxonomy
WHERE genus = 'Acacia';

-- b) Wheat type with longest DNA sequence
SELECT t.species, MAX(r.length) AS longest_sequence
FROM rfamseq r
JOIN taxonomy t ON r.tax_id = t.tax_id
WHERE t.genus = 'Triticum'
GROUP BY t.species
ORDER BY longest_sequence DESC
LIMIT 1;

-- c) Paginated list of families with DNA length > 1,000,000
SELECT f.rfam_acc, f.family, MAX(r.length) AS max_length
FROM rfamseq r
JOIN family f ON r.rfam_acc = f.rfam_acc
GROUP BY f.rfam_acc, f.family
HAVING MAX(r.length) > 1000000
ORDER BY max_length DESC
LIMIT 15 OFFSET 120;