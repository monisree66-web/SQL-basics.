-- 1. Published posts with their authors
SELECT p.title, a.name AS author FROM posts p JOIN authors a ON a.id=p.author_id WHERE p.published=1 ORDER BY p.created DESC;
-- 2. Posts with author and category
SELECT p.title, a.name AS author, c.name AS category FROM posts p JOIN authors a ON a.id=p.author_id JOIN categories c ON c.id=p.category_id;
-- 3. Number of posts per author, including authors with none
SELECT a.name, COUNT(p.id) AS posts FROM authors a LEFT JOIN posts p ON p.author_id=a.id GROUP BY a.id ORDER BY posts DESC;
-- 4. Total views per category
SELECT c.name, SUM(p.views) AS total_views FROM categories c JOIN posts p ON p.category_id=c.id GROUP BY c.id ORDER BY total_views DESC;
-- 5. Comment count per post
SELECT p.title, COUNT(cm.id) AS comments FROM posts p LEFT JOIN comments cm ON cm.post_id=p.id GROUP BY p.id ORDER BY comments DESC;
-- 6. Authors with more than 200 total views
SELECT a.name, SUM(p.views) AS total_views FROM authors a JOIN posts p ON p.author_id=a.id GROUP BY a.id HAVING SUM(p.views)>200;
-- 7. Number of posts per tag
SELECT t.name, COUNT(pt.post_id) AS posts FROM tags t JOIN post_tags pt ON pt.tag_id=t.id GROUP BY t.id ORDER BY posts DESC;
-- 8. Posts that have no comments
SELECT p.title FROM posts p LEFT JOIN comments cm ON cm.post_id=p.id WHERE cm.id IS NULL;
-- 9. Average views of published posts per author
SELECT a.name, ROUND(AVG(p.views),1) AS avg_views FROM authors a JOIN posts p ON p.author_id=a.id WHERE p.published=1 GROUP BY a.id;
-- 10. Posts per month and their views
SELECT strftime('%Y-%m',created) AS month, COUNT(*) AS posts, SUM(views) AS views FROM posts GROUP BY month ORDER BY month;
