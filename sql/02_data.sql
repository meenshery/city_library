BEGIN;

SELECT setseed(0.42);

INSERT INTO genres (name)
VALUES
    ('Классическая литература'),
    ('Детектив'),
    ('Научная фантастика'),
    ('Фэнтези'),
    ('Романтика'),
    ('История'),
    ('Психология'),
    ('Научно-популярная литература'),
    ('Приключения'),
    ('Биография');

INSERT INTO authors (full_name, country)
VALUES
    ('Александр Ветров', 'Россия'),
    ('Мария Северина', 'Россия'),
    ('Виктор Ланской', 'Беларусь'),
    ('Елена Миронова', 'Россия'),
    ('Андрей Соколов', 'Россия'),
    ('Анна Речная', 'Беларусь'),
    ('Даниил Орлов', 'Россия'),
    ('София Левина', 'Россия'),
    ('Михаил Гранов', 'Беларусь'),
    ('Ольга Снежина', 'Россия'),
    ('Джеймс Уэст', 'Великобритания'),
    ('Эмили Браун', 'Великобритания'),
    ('Дэниел Миллер', 'США'),
    ('Сара Уилсон', 'США'),
    ('Томас Грин', 'Канада'),
    ('Элизабет Мур', 'Великобритания'),
    ('Роберт Кларк', 'США'),
    ('Лора Бейкер', 'Канада'),
    ('Мартин Хилл', 'Великобритания'),
    ('Элис Паркер', 'США'),
    ('Луи Бернар', 'Франция'),
    ('Камиль Дюпон', 'Франция'),
    ('Пьер Лоран', 'Франция'),
    ('Анна Вебер', 'Германия'),
    ('Лукас Фишер', 'Германия'),
    ('Марта Келлер', 'Германия'),
    ('Марко Росси', 'Италия'),
    ('София Конти', 'Италия'),
    ('Карлос Моралес', 'Испания'),
    ('Лусия Наварро', 'Испания'),
    ('Юки Аояма', 'Япония'),
    ('Хару Такахаси', 'Япония'),
    ('Акира Мори', 'Япония'),
    ('Эрик Лунд', 'Швеция'),
    ('Ингрид Берг', 'Норвегия'),
    ('Оскар Нильсен', 'Дания'),
    ('Магда Новак', 'Польша'),
    ('Томаш Зелинский', 'Польша'),
    ('Ян Горак', 'Чехия'),
    ('Эва Свободова', 'Чехия');

INSERT INTO books
    (title, genre_id, publication_year, page_count)
VALUES
    ('Дом у северной реки', 1, 1985, 420),
    ('Последнее письмо', 1, 1978, 280),
    ('Тихие улицы', 1, 1991, 340),
    ('Осенний сад', 1, 1964, 190),
    ('По другую сторону окна', 1, 1982, 510),
    ('Город без времени', 1, 1995, 380),

    ('Дело о чёрном конверте', 2, 2021, 320),
    ('Свидетель полуночи', 2, 2019, 280),
    ('Исчезновение на вокзале', 2, 2023, 410),
    ('Седьмая улика', 2, 2020, 250),
    ('Комната без дверей', 2, 2024, 360),
    ('Тень незнакомца', 2, 2017, 300),

    ('За пределами орбиты', 3, 2022, 460),
    ('Последний сигнал', 3, 2018, 320),
    ('Станция Альфа', 3, 2024, 390),
    ('Память машин', 3, 2020, 280),
    ('Красная планета', 3, 2016, 520),
    ('Океан звёзд', 3, 2023, 580),

    ('Хроники пепельного леса', 4, 2023, 610),
    ('Корона из стекла', 4, 2021, 480),
    ('Земли вечной ночи', 4, 2019, 540),
    ('Башня забытых имён', 4, 2024, 390),
    ('Песнь белого дракона', 4, 2018, 650),
    ('Хранители тумана', 4, 2022, 420),

    ('До следующей весны', 5, 2024, 240),
    ('Два билета на юг', 5, 2021, 280),
    ('Между нами океан', 5, 2020, 320),
    ('Лето без прощаний', 5, 2023, 190),
    ('Твои незаконченные письма', 5, 2022, 260),
    ('Однажды в декабре', 5, 2019, 310),

    ('Города ушедших эпох', 6, 2015, 450),
    ('История повседневности', 6, 2018, 380),
    ('Империи и их границы', 6, 2020, 620),
    ('Век великих перемен', 6, 2012, 540),
    ('Дорогами Средневековья', 6, 2021, 410),
    ('Хроники старой Европы', 6, 2017, 570),

    ('Искусство понимать себя', 7, 2023, 210),
    ('Привычки и решения', 7, 2021, 280),
    ('Психология общения', 7, 2020, 340),
    ('Эмоции и память', 7, 2024, 260),
    ('Внутренние границы', 7, 2022, 180),
    ('Механика внимания', 7, 2019, 310),

    ('Невидимый мир', 8, 2022, 350),
    ('Анатомия Вселенной', 8, 2019, 480),
    ('Как устроена память', 8, 2021, 290),
    ('Тайны глубокого океана', 8, 2023, 320),
    ('Эволюция жизни', 8, 2017, 560),
    ('Физика повседневности', 8, 2020, 240),

    ('На краю материка', 9, 2020, 310),
    ('Тропы неизвестных земель', 9, 2016, 380),
    ('Остров за горизонтом', 9, 2022, 420),
    ('Путь через пустыню', 9, 2019, 270),
    ('Северная экспедиция', 9, 2024, 350),
    ('Карта потерянного мира', 9, 2018, 490),

    ('Жизнь среди книг', 10, 2018, 280),
    ('Дневник путешественника', 10, 2015, 340),
    ('Портрет художника', 10, 2022, 410),
    ('Человек и его эпоха', 10, 2010, 520),
    ('Воспоминания архитектора', 10, 2020, 380),
    ('История одного открытия', 10, 2023, 310);

INSERT INTO book_authors (book_id, author_id)
SELECT
    book_id,
    (book_id - 1) % 40 + 1
FROM books;

INSERT INTO book_authors (book_id, author_id)
SELECT
    book_id,
    (book_id + 12) % 40 + 1
FROM books
WHERE book_id % 4 = 0;

-- Генерация читателей

INSERT INTO readers
    (full_name, birth_date, email, registration_date)
SELECT
    (ARRAY[
        'Александр', 'Мария', 'Дмитрий',
        'Анна', 'Иван', 'Елена',
        'Артём', 'София', 'Максим', 'Ольга'
    ])[(i - 1) % 10 + 1]
    || ' ' ||
    (ARRAY[
        'Ким', 'Бондаренко', 'Коваленко',
        'Шевченко', 'Руденко', 'Савченко',
        'Петренко', 'Бойко', 'Мельник', 'Ткаченко'
    ])[(i - 1) / 10 + 1],

    make_date(
        CASE (i - 1) % 5
            WHEN 0 THEN 2002 + i % 6
            WHEN 1 THEN 1991 + i % 9
            WHEN 2 THEN 1976 + i % 14
            WHEN 3 THEN 1961 + i % 14
            ELSE 1945 + i % 15
        END,
        1 + i % 12,
        1 + i % 28
    ),

    'reader_' || i || '@example.com',

    DATE '2024-01-01' + (i * 3 % 365)

FROM generate_series(1, 100) AS s(i)
ORDER BY i;

-- Генерация выдач

WITH monthly_plan (month_no, loan_count) AS (
    VALUES
        (1, 50),
        (2, 45),
        (3, 42),
        (4, 37),
        (5, 35),
        (6, 28),
        (7, 25),
        (8, 30),
        (9, 45),
        (10, 50),
        (11, 55),
        (12, 58)
),

loan_samples AS MATERIALIZED (
    SELECT
        1 + floor(random() * 90)::INTEGER AS reader_id,

        make_date(2025, month_no, 1)
        + floor(
            random() * (
                (make_date(2025, month_no, 1)
                + INTERVAL '1 month')::DATE
                - make_date(2025, month_no, 1)
            )
        )::INTEGER AS loan_date,

        random() AS genre_choice,
        random() AS book_choice,
        random() AS fallback_choice,
        random() AS duration_noise

    FROM monthly_plan
    CROSS JOIN LATERAL generate_series(1, loan_count)
),

-- Выбор жанра по возрасту

age_samples AS (
    SELECT
        s.*,
        EXTRACT(
            YEAR FROM AGE(s.loan_date, r.birth_date)
        )::INTEGER AS reader_age
    FROM loan_samples s
    JOIN readers r ON s.reader_id = r.reader_id
),

genre_samples AS (
    SELECT *,
        CASE
            WHEN genre_choice < 0.65 THEN
                CASE
                    WHEN reader_age < 25 THEN
                        CASE WHEN genre_choice < 0.325
                            THEN 4 ELSE 3 END
                    WHEN reader_age < 35 THEN
                        CASE WHEN genre_choice < 0.325
                            THEN 2 ELSE 7 END
                    WHEN reader_age < 50 THEN
                        CASE WHEN genre_choice < 0.325
                            THEN 2 ELSE 8 END
                    WHEN reader_age < 65 THEN
                        CASE WHEN genre_choice < 0.325
                            THEN 1 ELSE 6 END
                    ELSE
                        CASE WHEN genre_choice < 0.325
                            THEN 1 ELSE 10 END
                END
            ELSE 1 + floor(fallback_choice * 10)::INTEGER
        END AS selected_genre
    FROM age_samples
),

selected_books AS MATERIALIZED (
    SELECT *,
        (selected_genre - 1) * 6 +
        CASE
            WHEN book_choice < 0.35 THEN 1
            ELSE 2 + floor(random() * 5)::INTEGER
        END AS book_id
    FROM genre_samples
),

-- Расчет срока пользования

loan_duration AS (
    SELECT
        s.reader_id,
        s.book_id,
        s.loan_date,
        GREATEST(
            1,
            LEAST(
                55,
                round(
                    3 + b.page_count / 35.0
                    + (s.duration_noise - 0.5) * 24
                )::INTEGER
            )
        ) AS borrowing_days
    FROM selected_books s
    JOIN books b ON s.book_id = b.book_id
)

INSERT INTO loans
    (reader_id, book_id, loan_date, due_date, return_date)
SELECT
    reader_id,
    book_id,
    loan_date,
    loan_date + 21,
    CASE
        WHEN loan_date + borrowing_days > DATE '2025-12-31'
            THEN NULL
        ELSE loan_date + borrowing_days
    END
FROM loan_duration;

INSERT INTO reservations
    (reader_id, book_id, reservation_date, status)
SELECT
    reader_id,
    book_id,
    GREATEST(
        DATE '2025-01-01',
        loan_date - (1 + floor(random() * 7)::INTEGER)
    ),
    'completed'
FROM loans
ORDER BY random()
LIMIT 60;

WITH reservation_samples AS (
    SELECT
        book_id,
        loan_date
    FROM loans
    ORDER BY random()
    LIMIT 40
),
numbered_reservations AS (
    SELECT *,
        ROW_NUMBER() OVER (ORDER BY random()) AS row_num
    FROM reservation_samples
)

INSERT INTO reservations
    (reader_id, book_id, reservation_date, status)
SELECT
    1 + floor(random() * 100)::INTEGER,
    book_id,
    CASE
        WHEN row_num <= 10
            THEN DATE '2025-12-27'
            + floor(random() * 5)::INTEGER
        ELSE loan_date
    END,
    CASE
        WHEN row_num <= 10 THEN 'pending'
        ELSE 'cancelled'
    END
FROM numbered_reservations;

COMMIT;