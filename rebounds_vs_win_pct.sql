-- Question: Do teams that lead in rebounds also win more games?
-- Insight: There is a correlation between the teams that led in rebounds and and the quantity of games they win. For example 
-- 1. The 2015 New York Liberty led the league in rebounds (73.50) during the regular season and ranked first in win percentage.
-- 2. The Same was true in 2016, when the New York Libertty again led he league in rebounds and finished 3rd in win percentage. 
-- 3. There are outliers, such as the 2017 LA Sparks and the 2018 Washington Mystics and LA Sparks. 
--    While offensive rebounds create additional shot opportunities, some teams may make up for a lack of rebounding with efficient scoring or other strengths.


SELECT SEASONS,TEAM,
SUM(REB) AS total_rebounds,
ROUND(AVG(WIN_PCT),3) AS total_wins, 
RANK() OVER(PARTITION BY SEASONS 
ORDER BY SUM(REB)DESC) AS ranked_rebounds,
RANK() OVER(PARTITION BY SEASONS 
ORDER BY SUM(WIN_PCT)DESC) AS  ranked_win_percentage
FROM team_stats_regular_season
WHERE SEASONS !=0 AND TEAM IS NOT NULL AND TEAM!= 'TEAM'
GROUP BY SEASONS, TEAM 
ORDER BY SEASONS, ranked_rebounds ASC;