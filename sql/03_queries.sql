-- Книги объемом более 400 страниц

SELECT
    title,
    page_count,
    publication_year
FROM books
WHERE page_count > 400
ORDER BY page_count DESC;


-- Кол-во выдач по жанрам

SELECT
    g.name AS genre,
    COUNT(l.loan_id) AS loan_count
FROM loans l
JOIN books b ON l.book_id = b.book_id
JOIN genres g ON b.genre_id = g.genre_id
GROUP BY g.name
ORDER BY loan_count DESC;


-- 10 самых популярных книг

SELECT
    b.title,
    COUNT(l.loan_id) AS loan_count
FROM loans l
JOIN books b ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY loan_count DESC, b.book_id
LIMIT 10;

-- Кол-во выдач по месяцам

SELECT
    EXTRACT(MONTH FROM loan_date) AS month,
    COUNT(*) AS loan_count
FROM loans
GROUP BY EXTRACT(MONTH FROM loan_date)
ORDER BY month;


-- Средний срок пользования книгами по жанрам

SELECT
    genre_name,
    ROUND(AVG(borrowing_days), 1) AS avg_borrowing_days
FROM v_loan_details
WHERE return_date IS NOT NULL
GROUP BY genre_name
ORDER BY avg_borrowing_days DESC;