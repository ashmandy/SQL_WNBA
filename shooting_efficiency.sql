-- Question: Compare shooting efficiency (FG%, 3P%, FT%) between top 5 teams by win%.

WITH Ranked AS( SELECT *,
ROW_NUMBER() OVER (
PARTITION BY TEAM, SEASONS
ORDER BY WIN_PCT DESC 
) AS ranking 
FROM  team_stats_regular_season)
SELECT 
TEAM,
WIN_PCT,
FG_PCT,
THREEP_PCT,
FT_PCT,
SEASONS
FROM Ranked
WHERE ranking =1 
ORDER BY WIN_PCT DESC
LIMIT 5;


