-- DDL: Data definition language
-- define or changes db structure
-- it can be roll back after drop
-- CREATE , ALTER, DROP

DROP TABLE IF EXISTS users;
CREATE TABLE users(
    id BIGINT  GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VRACHAR(100) NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INT CHECK(age>=18),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE users
ADD COLUMN phone TEXT,
ALTER COLUMN name TYPE VARCHAR(150),
ADD CONSTRAINT age_check CHECK(age>=18),
DROP COLUMN phone;

ALTER TABLE users RENAME COLUMN name TO full_name;

--DROP TABLE user CASCADE : it remove dependent obj also



-- DML: Data manipulation lang
-- it work with record inside the TABLE
-- INSERT, UPDATE, DELETE

INSERT INTO users(name,email,age)
VALUES ('beauty','beauty@gmail.com',21), 
('arn','arn@gmail.com','22')
RETURNING id,created_at;

--suppose node js backend creates user and immediately needs the generated ID.


--UPDATE: modify the existing records
UPDATE users
SET age=25,is_active=FALSE
WHERE id=1;

--without where every row get updated.
-- DELETE : selected row or all row if don't use WHERE
-- TRUNCATE: all rows table structure same
-- DROP: ENTIRE table with struture removed


--SELECT: retrieving data from one or more tables 
-- WHERE filter row based on condition. 


--IN: matching multiple VALUES
-- without in:
-- SELECT * FROM users WHERE id=1 OR id=2 OR id=3 


-- with in:
SELECT * FROM user WHERE id IN (1,2,3);

-- BETWEEN: select the val within range includes both END
WHERE amount BETWEEN 500 AND 1000;

-- LIKE(case sensitive)/ILIKE(specific case insensitive):
-- % for zero or more char
-- _ for only one char

WHERE name LIKE 'eau%' : start with eau
%eau : end with eau
%eau% : contain eau
e__ : four char names starting with e 


--IS NULL:
--NULL means missing or unknkwon DATABASE 

--DISTINCT: remove duplicates row from result
SELECT DISTINCT status,user_id FROM orders;


--ORDER BY: sort the result
-- ASC AND DESC
SELECT * FROM users ORDER BY age ASC;


--LIMIT AND OFFSET: used for pagination
SELECT * FROM user ORDER BY name LIMIT 10 OFFSET 10;
-- OFFSET=(page-1)*page_size




