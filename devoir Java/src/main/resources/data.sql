INSERT INTO users (id, name, email) VALUES (1, 'Alice', 'alice@example.com');
INSERT INTO users (id, name, email) VALUES (2, 'Bob', 'bob@example.com');

INSERT INTO tasks (id, title, done, user_id) VALUES (1, 'Acheter du lait', false, 1);
INSERT INTO tasks (id, title, done, user_id) VALUES (2, 'Réviser Spring', true, 1);
INSERT INTO tasks (id, title, done, user_id) VALUES (3, 'Aller courir', false, 2);