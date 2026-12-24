SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM purchases AS p
INNER JOIN learners AS l ON p.learner_id = l.learner_id
INNER JOIN courses AS c ON p.course_id = c.course_id
ORDER BY p.purchase_date, l.full_name;
SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM learners AS l
LEFT JOIN purchases AS p ON l.learner_id = p.learner_id
LEFT JOIN courses AS c ON p.course_id = c.course_id
ORDER BY l.learner_id, p.purchase_date;
SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_id,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM learners AS l
LEFT JOIN purchases AS p ON l.learner_id = p.learner_id
RIGHT JOIN courses AS c ON p.course_id = c.course_id
ORDER BY c.course_id, p.purchase_date;