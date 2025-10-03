-- Question: Which teams had the highest average points per game each season?
-- Logic: The sum total of points divided by the sum total of games played.
-- Logic: SEASONS = SEASONs, excluse rows where seasons is zero. IS NOT NULL, excludes rows where TEAM is completely missing.
-- Logic: TEAM !='' ensures there's no empty strings, it excludes empty team names.  
-- Insight:2015,2016-Chicago SKY, 2017- DALLAS Wings/Connecticut Sun,2018-Connecticut Sun,2019-WAshington Mystics, 2020,2021,2022,2023,2024-LV Aces, 2021- 

SELECT SEASONS,TEAM, 
ROUND(SUM(PTS)/SUM(GP),2)AS avg_points_per_game
FROM team_stats_regular_season 
WHERE SEASONS NOT IN ('0', 'SEASON') AND TEAM IS NOT NULL 
AND TEAM !=''
GROUP BY SEASONS, TEAM
ORDER BY SEASONS, avg_points_per_game ASC;

-- Highest average points per playoff game each season.

SELECT SEASON, TEAM,
ROUND(SUM(PTS)/SUM(GP),2) AS avg_points_per_playoff_game
FROM team_playoffs
WHERE SEASON NOT IN('0', 'SEASON') AND TEAM IS NOT NULL AND TEAM !=''
GROUP BY SEASON, TEAM
ORDER BY SEASON DESC, avg_points_per_playoff_game DESC;

