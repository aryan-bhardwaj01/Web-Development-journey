SELECT DISTINCT CITY 
FROM STATION 
WHERE MOD(ID, 2) = 0 ;

-- Your alternative approach using % is also valid in PostgreSQL and MySQL.
-- - MOD(ID, 2) = 0 checks whether the ID is even.
-- - (ID % 2) = 0 performs the same check using the modulo operator.  { valid in postgreSQL and mysql both}