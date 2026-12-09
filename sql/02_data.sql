INSERT INTO clients (full_name, age, gender, registration_date)
VALUES
('Анна Иванова', 24, 'Female', '2025-01-05'),
('Мария Петрова', 28, 'Female', '2025-01-08'),
('Елена Смирнова', 35, 'Female', '2025-01-10'),
('Ольга Соколова', 42, 'Female', '2025-01-12'),
('Анастасия Волкова', 23, 'Female', '2025-01-15'),
('Дарья Морозова', 26, 'Female', '2025-01-17'),
('Виктория Новикова', 30, 'Female', '2025-01-20'),
('Алина Фёдорова', 22, 'Female', '2025-01-22'),
('Кристина Попова', 27, 'Female', '2025-01-25'),
('София Орлова', 21, 'Female', '2025-01-28'),
('Александр Козлов', 29, 'Male', '2025-01-06'),
('Дмитрий Лебедев', 34, 'Male', '2025-01-09'),
('Максим Васильев', 25, 'Male', '2025-01-11'),
('Артём Павлов', 31, 'Male', '2025-01-14'),
('Иван Семёнов', 38, 'Male', '2025-01-16'),
('Михаил Голубев', 44, 'Male', '2025-01-19'),
('Сергей Виноградов', 33, 'Male', '2025-01-21'),
('Никита Богданов', 24, 'Male', '2025-01-23'),
('Екатерина Белова', 32, 'Female', '2025-01-24'),
('Полина Медведева', 25, 'Female', '2025-01-26'),
('Юлия Тарасова', 40, 'Female', '2025-01-27'),
('Карина Жукова', 29, 'Female', '2025-01-29'),
('Марина Крылова', 36, 'Female', '2025-01-30'),
('Валерия Кузнецова', 23, 'Female', '2025-01-31'),
('Андрей Егоров', 45, 'Male', '2025-01-07'),
('Роман Николаев', 37, 'Male', '2025-01-13'),
('Ирина Алексеева', 48, 'Female', '2025-01-18'),
('Наталья Максимова', 39, 'Female', '2025-01-04'),
('Татьяна Захарова', 52, 'Female', '2025-01-03'),
('Алексей Комаров', 27, 'Male', '2025-01-02');

INSERT INTO trainers (full_name, specialization, experience_years)
VALUES
('Анна Дмитриева', 'Strength', 6),
('Алексей Петров', 'Strength', 8),
('Мария Кузнецова', 'Pilates', 5),
('Елена Волкова', 'Yoga', 7),
('Дмитрий Иванов', 'Functional', 4),
('Ольга Смирнова', 'Stretching', 3),
('Максим Орлов', 'Strength', 10),
('Виктория Белова', 'Pilates', 4),
('Артём Соколов', 'Functional', 6),
('Юлия Морозова', 'Yoga', 5);

INSERT INTO visits (client_id, trainer_id, visit_date, price)
SELECT
    (random() * 29)::int + 1,
    trainer_id,
    DATE '2025-02-01' + (random() * 180)::int,
    CASE
        WHEN specialization = 'Strength' THEN 2500
        WHEN specialization = 'Functional' THEN 2000
        WHEN specialization = 'Pilates' THEN 1800
        WHEN specialization = 'Yoga' THEN 1500
        ELSE 1200
    END
FROM generate_series(1, 200) AS g(n)
JOIN trainers
    ON trainers.trainer_id =
    CASE
        WHEN n % 2 = 0 THEN 1
        ELSE (n % 10) + 1
    END;
