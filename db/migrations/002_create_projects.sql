-- 002_create_projects.sql
-- A project belongs to one user (its owner).
-- Replace each ____ so the file matches the table described in the lab sheet.
CREATE TABLE projects (
  id       SERIAL PRIMARY KEY,
  owner_id INT NOT NULL REFERENCES users(id),
  name     TEXT NOT NULL);
