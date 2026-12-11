-- 003_create_tasks.sql
-- Write the whole CREATE TABLE yourself. The columns are listed in the lab sheet (Part 2, step 6).
-- Tip: copy the shape of 001 and 002.
CREATE TABLE tasks (
  id          SERIAL PRIMARY KEY,
  project_id  INT NOT NULL REFERENCES projects(id),
  description TEXT NOT NULL,
  completed   BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT tasks_title_check CHECK (length(trim(description)) > 0)
);

