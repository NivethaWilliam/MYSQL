SELECT
    c.course_id,
    c.course_name,
    SUM(p.quantity) AS total_quantity_sold
FROM courses AS c
INNER JOIN purchases AS p ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_quantity_sold DESC, c.course_name
LIMIT 3;
SELECT
    c.category,
    FORMAT(COALESCE(SUM(p.quantity * c.unit_price), 0), 2) AS total_revenue,
    COUNT(DISTINCT p.learner_id) AS unique_learners
FROM courses AS c
LEFT JOIN purchases AS p ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY COALESCE(SUM(p.quantity * c.unit_price), 0) DESC,
         c.category;
         SELECT
    l.learner_id,
    l.full_name AS learner_name,
    COUNT(DISTINCT c.category) AS categories_purchased
FROM learners AS l
INNER JOIN purchases AS p ON l.learner_id = p.learner_id
INNER JOIN courses AS c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1
ORDER BY categories_purchased DESC, l.full_name;
SELECT
    c.course_id,
    c.course_name,
    c.category,
    FORMAT(c.unit_price, 2) AS unit_price
FROM courses AS c
LEFT JOIN purchases AS p ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL
ORDER BY c.course_name;