-- Question: What is the win percentage trend for a specific team (Chicago Sky) from 2015 to 2024?
-- Logic: Filter for rows where TEAM = 'Chicago Sky' and SEASONS between 2015 and 2024.
-- Logic: Round WIN_PCT to 3 decimal places for clarit.
-- Logic: Order results by SEASONS to show the trend over time.


SELECT SEASONS, TEAM,
ROUND(WIN_PCT,3) AS win_percentage
FROM  team_stats_regular_season
WHERE TEAM = 'Chicago Sky' AND SEASONS BETWEEN 2015 AND 2024
ORDER BY SEASONS ASC;


-- Playoff win percentage from 2015 to 2024.

SELECT SEASON, TEAM, 
ROUND(WIN_PCT, 3) AS playoff_win_percentage
FROM team_playoffs
WHERE TEAM = 'Chicago Sky' AND SEASON BETWEEN 2015 AND 2024
ORDER BY SEASON ASC;

-- Win_pct comparison between regular season and playoffs 

SELECT rs.SEASONS, rs.TEAM,
ROUND(rs.WIN_PCT,3) AS reg_win_pct,
ROUND(ps.WIN_PCT,3) AS playoff_win_pct,
ROUND(rs.WIN_PCT - ps.WIN_PCT,3) AS diff_in_win_pct
FROM team_stats_regular_season rs
JOIN team_playoffs ps
ON rs.SEASONS = ps.SEASON AND rs.TEAM = ps.TEAM
WHERE rs.TEAM= 'Chicago Sky'
ORDER BY rs.SEASONS;



