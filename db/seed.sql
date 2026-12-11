-- seed.sql
-- Safe to run again and again: it empties the tables first and restarts the ids at 1.
TRUNCATE tasks, projects, users RESTART IDENTITY CASCADE;

INSERT INTO users (email, name) VALUES
  ('amina@example.com', 'Amina'),
  ('ben@example.com', 'Ben'),
  ('chloe@example.com', 'Chloe');

INSERT INTO projects (owner_id, name) VALUES 
(1, 'Web App'),
(1, 'Study Plan'),
(2, 'Lab 9'),
(2, 'Someday');

-- TODO: insert the 8 tasks from the lab sheet (Part 3, step 5).
INSERT INTO tasks (id,project_id, description, completed) VALUES 
(1, 1, 'Set up the repo', true), 
(2, 1, 'Build the task list', true),
(3, 1, 'Add the new-task form', false),
(4, 1, 'Fix the bugs', false),
(5, 2, 'Read chapter 8', false),
(6, 2, 'Practice SQL', false),
(7, 3, 'Start postgres in docker', true),
(8, 3, 'Write migration ', false);
 