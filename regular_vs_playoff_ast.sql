-- Question: What’s the average number of team assists per game in the regular season vs. playoffs?
 
SELECT rs.SEASONS, rs.TEAM,
ROUND(SUM(rs.AST)/SUM(rs.GP),2) AS avg_reg_ast,
ROUND(SUM(ps.AST)/SUM(ps.GP),2)AS avg_playoff_ast,
ROUND(
(SUM(ps.AST) / SUM(ps.GP)) - (SUM(rs.AST)/SUM(rs.GP)),2) AS ast_diff
FROM team_stats_regular_season rs
JOIN team_playoffs ps
ON rs.SEASONS = ps.SEASON AND rs.TEAM = ps.TEAM
GROUP BY rs.SEASONS,rs.TEAM
ORDER BY rs.SEASONS, rs.TEAM;


   -- Validating the output of the above query by using a specific team. 
SELECT SEASONS, TEAM,
ROUND(SUM(AST)/SUM(GP),2) AS chicago_avg_ast
FROM team_stats_regular_season
WHERE TEAM='CHICAGO SKY' AND SEASONS= 2015
ORDER BY SEASONS, TEAM;
