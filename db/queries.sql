-- queries.sql
-- Write each query under its question. End every query with a semicolon.
-- Run the file with the command in the lab sheet (Part 4), or paste one query at a time into psql.

-- Q1 [Easy] Show every column of every task.
  SELECT * FROM tasks;


-- Q2 [Easy] Show the titles of tasks that are not done.
SELECT description FROM tasks WHERE completed = false;

-- Q3 [Easy] Show title and done for all tasks, sorted by title A to Z.
SELECT description, completed FROM tasks ORDER BY description ASC;

-- Q4 [Easy] Count how many tasks are done.
SELECT COUNT(*) FROM tasks WHERE completed = true;

-- Q5 [Intermediate] Show each task title with the name of its project (call the column project).
SELECT tasks.description AS title, projects.name AS project
FROM tasks
JOIN projects ON tasks.project_id = projects.id;

-- Q6 [Intermediate] Show title, project name and owner name for tasks that are not done, sorted by owner then title.
SELECT tasks.description AS title, projects.name AS project, users.name AS owner
FROM tasks
JOIN projects ON tasks.project_id = projects.id
JOIN users ON projects.owner_id = users.id
WHERE tasks.completed = false
ORDER BY owner, title;

-- Q7 [Intermediate] Show every project name with its number of tasks (task_count). Projects with no tasks must show 0.
SELECT projects.name AS project, COUNT(tasks.id) AS task_count
FROM projects
LEFT JOIN tasks ON projects.id = tasks.project_id
GROUP BY projects.name;

-- Q8 [Intermediate] Show the names of users who own no projects.
SELECT users.name
FROM users
LEFT JOIN projects ON users.id = projects.owner_id
WHERE projects.id IS NULL;  

-- Q9 [Intermediate] For each owner, count their tasks that are not done (open_tasks).
SELECT users.name AS owner, COUNT(tasks.id) AS open_tasks
FROM users
LEFT JOIN projects ON users.id = projects.owner_id
LEFT JOIN tasks ON projects.id = tasks.project_id AND tasks.completed = false
GROUP BY users.name;

-- Q10 [Easy] Mark the task 'Fix the bugs' as done, then show all tasks that are done.
UPDATE tasks
SET completed = true
WHERE description = 'Fix the bugs';
