-- 1. Тренировки стоимостью от 2000 рублей
SELECT *
FROM visits
WHERE price >= 2000
ORDER BY price DESC;

-- 2. Посещаемость и выручка по месяцам
SELECT
    DATE_TRUNC('month', visit_date) AS month,
    COUNT(*) AS visit_count,
    SUM(price) AS revenue
FROM visits
GROUP BY DATE_TRUNC('month', visit_date)
ORDER BY month;

-- 3. Информация о посещениях клиентов
SELECT
    clients.full_name,
    visits.visit_date,
    visits.price
FROM visits
JOIN clients
    ON visits.client_id = clients.client_id
ORDER BY visits.visit_date;

-- 4. Пять тренеров с наибольшей выручкой
SELECT
    trainers.full_name,
    SUM(visits.price) AS revenue
FROM visits
JOIN trainers
    ON visits.trainer_id = trainers.trainer_id
GROUP BY trainers.trainer_id, trainers.full_name
ORDER BY revenue DESC
LIMIT 5;

-- 5. Популярность направлений тренировок
SELECT
    trainers.specialization,
    COUNT(visits.visit_id) AS visit_count,
    AVG(visits.price) AS average_price,
    SUM(visits.price) AS revenue
FROM visits
JOIN trainers
    ON visits.trainer_id = trainers.trainer_id
GROUP BY trainers.specialization
ORDER BY visit_count DESC;