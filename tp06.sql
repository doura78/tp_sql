a) SET SQL_SAFE_UPDATES = 0;

UPDATE article
SET designation = LOWER(designation)
WHERE id = 2;

b) SET SQL_SAFE_UPDATES = 0;

UPDATE article
SET designation = UPPER(designation)
WHERE prix > 25;