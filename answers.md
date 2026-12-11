5.7 Write one sentence in your own words: why is it good that the database refuses these, even if the app also checks the data?
to ensure that data entered through postgres is also checked and checking is not done during runtime only 
7.4 Why do we add migration 004 instead of editing 003? 
Every migration means changes in the table.We add migration 004 instead of editing migration 003 because migrations record the history of database changes. Migration 003 may have already been executed, so creating migration 004 ensures that existing databases can receive the new column without losing track of previous changes.

What does a foreign key protect against? 
A foreign key protects the relationship between two tables. More specifically, it prevents a record from referencing something that doesn't exist in the related table.

Which query was hardest, and what did you do when it did not work? when proving 5.1 i faced some difficulties i was not getting the expected error which was foreign key related error instead i was getting primary key error.