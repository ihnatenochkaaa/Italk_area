USE `ltalk`;

-- 1. Форматований список курсів: ID (4 символи з нулями), [Код мови] :: [Назва], [Рівень - Назва рівня] у верхньому регістрі
SELECT
    LPAD(c.course_id, 4, '0') AS 'Course ID',
    CONCAT(l.language_code, ' :: ', c.title) AS 'Course Name',
    UPPER(CONCAT(cl.level_code, ' - ', cl.level_name)) AS 'Level Category'
FROM `courses` AS c
JOIN `languages` AS l ON c.language_id = l.language_id
JOIN `course_levels` AS cl ON c.level_id = cl.level_id
ORDER BY l.language_name, cl.sort_order;

-- 2. Виручка від продажів курсів помісячно з розбивкою по кварталах
SELECT
    LPAD(MONTH(e.enrolled_at), 2, '0') AS `Month`,
    FORMAT(SUM(e.price_paid), 2) AS `Total revenue`,
    CONCAT('Quarter ', QUARTER(e.enrolled_at), '-', YEAR(e.enrolled_at)) AS `Sales Period`
FROM `enrollments` AS e
WHERE e.status <> 'cancelled'
GROUP BY
    `Sales Period`,
    `Month`
ORDER BY
    MIN(e.enrolled_at);

-- 3. Курси, які принесли найбільший дохід (більше 5000 грн)
SELECT
    c.course_id AS 'Course ID',
    c.title AS 'Course Title',
    c.price AS 'Course Price',
    COUNT(e.enrollment_id) AS 'Enrollments Count',
    ROUND(SUM(e.price_paid), 2) AS 'Total Amount'
FROM `courses` AS c
JOIN `enrollments` AS e ON c.course_id = e.course_id
WHERE e.status <> 'cancelled'
GROUP BY c.course_id, c.title, c.price
HAVING SUM(e.price_paid) > 5000
ORDER BY SUM(e.price_paid) DESC;

-- 4. ТОП-10 студентів за загальною сумою оплат
SELECT
    LPAD(u.user_id, 3, '0') AS 'Student ID',
    u.last_name AS 'Student Last Name',
    u.first_name AS 'Student First Name',
    ROUND(SUM(e.price_paid), 2) AS 'Total Amount'
FROM `users` AS u
JOIN `enrollments` AS e ON u.user_id = e.student_id
WHERE e.status <> 'cancelled'
GROUP BY u.user_id, u.last_name, u.first_name
ORDER BY SUM(e.price_paid) DESC
LIMIT 10;
