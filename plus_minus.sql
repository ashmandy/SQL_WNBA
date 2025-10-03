-- Question: Which team had the best point differential (+/-) in each season?

SELECT SEASONS, TEAM, PLUS_MINUS,
ROW_NUMBER() OVER (
PARTITION BY SEASONS 
ORDER BY PLUS_MINUS DESC
    ) AS ranked_plus_minus
FROM team_stats_regular_season
WHERE SEASONS != 0 
AND TEAM IS NOT NULL 
AND TEAM != 'TEAM'
ORDER BY SEASONS, ranked_plus_minus;