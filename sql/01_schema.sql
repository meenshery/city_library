BEGIN;

CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    genre_id INTEGER NOT NULL REFERENCES genres(genre_id),
    publication_year INTEGER NOT NULL CHECK (publication_year BETWEEN 1450 AND 2025),
    page_count INTEGER NOT NULL CHECK (page_count > 0)
);

CREATE TABLE book_authors (
    book_id INTEGER REFERENCES books(book_id),
    author_id INTEGER REFERENCES authors(author_id),
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE readers (
    reader_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    registration_date DATE NOT NULL,
    CHECK (registration_date > birth_date)
);

CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    reader_id INTEGER NOT NULL REFERENCES readers(reader_id),
    book_id INTEGER NOT NULL REFERENCES books(book_id),
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    CHECK (due_date > loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);

CREATE TABLE reservations (
    reservation_id SERIAL PRIMARY KEY,
    reader_id INTEGER NOT NULL REFERENCES readers(reader_id),
    book_id INTEGER NOT NULL REFERENCES books(book_id),
    reservation_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CHECK (status IN ('pending', 'completed', 'cancelled'))
);

CREATE VIEW v_loan_details AS
SELECT
    l.loan_id,
    l.reader_id,
    r.full_name AS reader_name,
    r.birth_date,
    EXTRACT(YEAR FROM AGE(l.loan_date, r.birth_date))::INTEGER AS reader_age,
    l.book_id,
    b.title AS book_title,
    g.name AS genre_name,
    b.publication_year,
    b.page_count,
    l.loan_date,
    l.due_date,
    l.return_date,
    l.return_date - l.loan_date AS borrowing_days
FROM loans l
JOIN readers r ON l.reader_id = r.reader_id
JOIN books b ON l.book_id = b.book_id
JOIN genres g ON b.genre_id = g.genre_id;

COMMIT;