-- Find a class by its prefix
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.classes (id TEXT PRIMARY KEY, language TEXT, week BIGINT);

INSERT INTO unishop.classes VALUES ('EN1', 'English', 1), ('EN2', 'English', 2), ('ES1', 'Spanish', 1), ('FR1', 'French', 1);

SELECT id, language
FROM unishop.classes
ORDER BY id;

SELECT id, week
FROM unishop.classes
WHERE id LIKE 'EN%'
ORDER BY week;
