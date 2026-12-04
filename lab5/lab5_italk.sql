USE `ltalk`;

-- 1. Усі записи на курси з назвою курсу, мовою, датою запису та даними студента
SELECT
    e.enrollment_id AS 'Enrollment ID',
    c.title AS 'Course Title',
    l.language_name AS 'Language',
    cl.level_code AS 'Level',
    e.enrolled_at AS 'Enrolled At',
    u.last_name AS 'Student Last Name',
    u.first_name AS 'Student First Name'
FROM `enrollments` AS e
INNER JOIN `courses` AS c ON e.course_id = c.course_id
INNER JOIN `languages` AS l ON c.language_id = l.language_id
INNER JOIN `course_levels` AS cl ON c.level_id = cl.level_id
INNER JOIN `users` AS u ON e.student_id = u.user_id
ORDER BY e.enrollment_id;

-- 2. Записи на курси англійської мови ('English') за період з 2025-03-01 по 2025-12-31 разом із викладачем
SELECT
    e.enrollment_id AS 'Enrollment ID',
    c.title AS 'Course Title',
    l.language_name AS 'Language',
    e.enrolled_at AS 'Enrolled At',
    t.last_name AS 'Tutor Last Name',
    t.first_name AS 'Tutor First Name'
FROM `enrollments` AS e
JOIN `courses` AS c ON e.course_id = c.course_id
JOIN `languages` AS l ON c.language_id = l.language_id
JOIN `course_tutors` AS ct ON c.course_id = ct.course_id AND ct.is_lead = TRUE
JOIN `users` AS t ON ct.tutor_id = t.user_id
WHERE l.language_name = 'English'
  AND e.enrolled_at BETWEEN '2025-03-01 00:00:00' AND '2025-12-31 23:59:59'
ORDER BY e.enrollment_id;

-- 3. Усі студенти та всі заявки на дзвінок (включно зі студентами без заявок і заявками без авторизації)
SELECT
    u.user_id AS 'User ID',
    u.last_name AS 'Last Name',
    u.first_name AS 'First Name',
    cr.request_id AS 'Request ID',
    cr.created_at AS 'Request Moment'
FROM `users` AS u
LEFT JOIN `call_requests` AS cr ON u.user_id = cr.user_id
WHERE u.role = 'student'

UNION

SELECT
    u.user_id AS 'User ID',
    u.last_name AS 'Last Name',
    u.first_name AS 'First Name',
    cr.request_id AS 'Request ID',
    cr.created_at AS 'Request Moment'
FROM `users` AS u
RIGHT JOIN `call_requests` AS cr ON u.user_id = cr.user_id
ORDER BY `Request ID`;
