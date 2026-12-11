-- 001_create_users.sql
-- Worked example: read it, then run it. Parts 2 and 3 of the lab follow this pattern.
CREATE TABLE users (
  id    SERIAL PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  name  TEXT NOT NULL
);
