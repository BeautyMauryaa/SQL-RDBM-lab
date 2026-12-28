-- what kind of value a col is allow to store

-- total 8 data types we have in this:
-- INT - whole num using 4 bytes
-- BIGINT -  larger whole number using 8 bytes
-- VARCHAR - store variable length character string
-- TEXT - variables length text without a declared length limit 
-- BOOLEAN - stores logical values(true false null)
-- TIMESTAMP WITH TIME ZONE - also called timestamptz 
-- UUID - Unversity Unique identifier
-- JSONB - json data in postgresql binary representation


CREATE TABLE practice(
    small_num INT,
    big_num BIGINT,
    email VARCHAR(200),
    note TEXT,
    is_Active BOOLEAN DEFAULT TRUE,
    created_time TIMESTAMPTZ,
    id UUID DEFAULT gen_random_uuid(),
    meta JSONB
)


INSERT INTO practice(small_num) VALUES (30000000);
INSERT INTO practive(email) VALUES('beauty@gmail.com');
SELECT 'yes'::boolean;
SELECT '{"a":1,"a":2}'::jsonb;
SELECT NULL :: boolean=false;



DROP TABLE IF EXISTS practice;

CREATE TABLE practice  (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100), 
    description TEXT,
    age INT,
    total_api_requests BIGINT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    metadata JSONB
);

INSERT INTO practice (
    name,
    description,
    age,
    total_api_requests,
    is_active,
    metadata
)

VALUES (
    'Beauty',
    'Backend engineering learner',
    23,
    5000000000,
    TRUE,
    '{"browser": "Chrome", "os": "Windows"}'
); 


--retrive jsonb data:

SELECT
    name,
    metadata ->> 'browser' AS browser
FROM practice_users;


-- inspect the column definitons 
-- psql : 
\d practicse


-- wal: write ahead log : postgresql safety notebook
-- connection pool: reuse a pre-opened set of db connection instaed of creating and closing a new connection for every single user req.
-- \d table_name => use to show complete table struct
-- gui best for visualizing schema and er diagram and quick data exports
-- psql cli best for linux production server (via ssh) amd automated ci/cd/sql scripts
