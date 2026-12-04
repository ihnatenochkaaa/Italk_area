USE `ltalk`;

-- 1. Усі зареєстровані користувачі, відсортовані за прізвищем
SELECT *
FROM `users`
ORDER BY `last_name` ASC;

-- 2. Унікальні ролі користувачів у системі в алфавітному порядку
SELECT DISTINCT `role`
FROM `users`
ORDER BY `role` ASC;

-- 3. Коротка інформація про опубліковані курси англійської мови (language_id = 1), відсортовані за назвою
SELECT `title`, `language_id`, `level_id`, `duration_hours`, `price`
FROM `courses`
WHERE `language_id` = 1
  AND `is_published` = TRUE
ORDER BY `title` ASC;

-- 4. Студенти, зареєстровані у 2025 році (період BETWEEN), відсортовані за прізвищем
SELECT `first_name`, `last_name`, `role`, `created_at`, `phone`
FROM `users`
WHERE `role` = 'student'
  AND `created_at` BETWEEN '2025-01-01 00:00:00' AND '2025-12-31 23:59:59'
ORDER BY `last_name` ASC;

-- 5. Опубліковані курси, в описі яких є практика speaking
SELECT *
FROM `courses`
WHERE `is_published` = TRUE
  AND `description` LIKE '%speaking%';

-- 6. Курси початкових рівнів (A1 або A2), в описі яких є grammar або speaking
SELECT *
FROM `courses`
WHERE `level_id` IN (1, 2)
  AND (`description` LIKE '%grammar%' OR `description` LIKE '%speaking%');

-- 7. Заявки на дзвінок, залишені неавторизованими відвідувачами (user_id IS NULL)
SELECT *
FROM `call_requests`
WHERE `user_id` IS NULL;
