-- Question: Which teams consistently make the playoffs?
 


SELECT TEAM,
COUNT(*) AS playoffs_made
FROM team_playoffs
WHERE SEASON BETWEEN 2020 AND 2024
GROUP BY TEAM
ORDER BY TEAM;


