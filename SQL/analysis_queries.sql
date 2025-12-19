-- 1. Total Sales by Year
SELECT g.Year_of_Release, SUM(s.NA_Sales) AS Total_Sales
FROM Sales s
JOIN Games g ON s.Games_game_id = g.game_id
GROUP BY g.Year_of_Release
ORDER BY g.Year_of_Release;

-- 2. Top Selling Games
SELECT g.name, SUM(s.NA_Sales) AS Total_Sales
FROM Games g
JOIN Sales s ON g.game_id = s.Games_game_id
GROUP BY g.name
ORDER BY Total_Sales DESC
LIMIT 10;

-- 3. Sales by Genre
SELECT ge.name AS Genre, SUM(s.NA_Sales) AS Total_Sales
FROM Sales s
JOIN Games g ON s.Games_game_id = g.game_id
JOIN Genres ge ON g.Genres_genre_id = ge.genre_id
GROUP BY ge.name
ORDER BY Total_Sales DESC;

-- 4. Sales by Region
SELECT SUM(NA_Sales) AS NA_Sales, SUM(EU_Sales) AS EU_Sales, SUM(JP_Sales) AS JP_Sales
FROM Sales;

-- 5. High-Rated Games
SELECT g.name, AVG(sc.critic_score) AS Avg_Critic_Score
FROM Games g
JOIN Scores sc ON g.game_id = sc.Games_game_id
GROUP BY g.name
HAVING AVG(sc.critic_score) > 80
ORDER BY Avg_Critic_Score DESC;

-- 6. Developer and Game Relationship
SELECT d.name AS Developer, COUNT(g.game_id) AS Total_Games
FROM Developers d
JOIN Games g ON d.developer_id = g.Developers_developer_id
GROUP BY d.name;

-- 7. Top Publishers by Sales
SELECT p.name AS Publisher, SUM(s.global_sales) AS Global_Sales
FROM Publishers p
JOIN Games g ON p.publisher_id = g.Publishers_publisher_id
JOIN Sales s ON g.game_id = s.Games_game_id
GROUP BY p.name
ORDER BY Global_Sales DESC
LIMIT 5;

-- 8. Average User Score of Top-Selling Games
SELECT g.name, AVG(sc.user_score) AS Avg_User_Score
FROM Games g
JOIN Scores sc ON g.game_id = sc.Games_game_id
JOIN Sales s ON g.game_id = s.Games_game_id
GROUP BY g.name
ORDER BY SUM(s.NA_Sales) DESC
LIMIT 10;

-- 9. View 1: Total Sales by Year
CREATE VIEW Yearly_Sales AS
SELECT g.Year_of_Release, SUM(s.NA_Sales) AS Total_Sales
FROM Sales s
JOIN Games g ON s.Games_game_id = g.game_id
GROUP BY g.Year_of_Release;

-- 10. View 2: Sales Analysis by Genre
CREATE VIEW Genre_Sales AS
SELECT ge.name AS Genre, SUM(s.NA_Sales) AS Total_Sales
FROM Sales s
JOIN Games g ON s.Games_game_id = g.game_id
JOIN Genres ge ON g.Genres_genre_id = ge.genre_id
GROUP BY ge.name;

-- 11. Stored Procedure: Sales by Year
DELIMITER //
CREATE PROCEDURE Get_Sales_By_Year()
BEGIN
    SELECT g.Year_of_Release, SUM(s.NA_Sales) AS Total_Sales
    FROM Sales s
    JOIN Games g ON s.Games_game_id = g.game_id
    GROUP BY g.Year_of_Release;
END //
DELIMITER ;

-- 12. Stored Procedure: Top Selling Games
DELIMITER //
CREATE PROCEDURE Get_Top_Selling_Games()
BEGIN
    SELECT g.name, SUM(s.NA_Sales) AS Total_Sales
    FROM Games g
    JOIN Sales s ON g.game_id = s.Games_game_id
    GROUP BY g.name
    ORDER BY Total_Sales DESC
    LIMIT 10;
END //
DELIMITER ;
