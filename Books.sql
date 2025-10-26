CREATE TABLE IF NOT EXISTS BOOKS(
    book_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    author TEXT ,
    year INTEGER,
    genre TEXT
);

INSERT INTO BOOKS (title, author, year, genre) VALUES 
('The Martian', 'Andy Weir', 2011, 'Science Fiction'),
('A Game of Thrones', 'George R.R. Martin', 1996, 'Fantasy')
('Gone Girl', 'Gillian Flynn', 2012, 'Thriller')
('Project Hail Mary', 'Andy Weir', 2021, 'Science Fiction')
('Dune', 'Frank Herbert', 1965, 'Science Fiction');

SELECT *
FROM BOOKS
WHERE title LIKE '%Game';

SELECT title, MAX(year) AS Newest_Book_Year
FROM BOOKS;

SELECT title, MIN(year) AS Oldest_Book_Year
FROM BOOKS;

SELECT *
FROM BOOKS
WHERE year = 2011 AND genre = 'Science Fiction';

SELECT *
FROM BOOKS
WHERE genre = 'Thriller' OR author = 'Andy Weir';

DELETE FROM BOOKS
WHERE title = 'Dune' AND book_id = 5;

UPDATE BOOKS
SET genre = 'Fantasy'
WHERE title = 'A Game of Thrones';

SELECT * FROM BOOKS;
