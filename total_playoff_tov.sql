-- QUESTION: Which team committed the most turnovers in the playoffs each year?
-- Logic: 1) From team_playoffs, total turnovers can be calculated by using (SUM(TOV)) for each team and season since we need total turnovers to compare team performances each season.
-- 2) Grouping by SEASON, TEAM allowed for the grouping of data for each team per season. since turnover totals are specific to a team and season combinition grouping by both works. 
-- 3) HAVING clause is used to filter for teams whose total turnovers match the maximum total for that season. HAVING was used instead of WHERE because, WHERE is used before aggregation is done 
-- HAVING filters after aggregation is done, which is needed since we're comparing the SUM(TOV).
-- 4) A sub query was used to calculate the maximum turnover total for each season.It groups by SEASON and TEAM, then filters to the season of the outer query using WHERE. This makes sure that I compared each team’s total turnovers only to others in the same season

SELECT TEAM, SEASON, 
       SUM(TOV) AS total_turnovers
FROM team_playoff_stats
GROUP BY SEASON, TEAM
HAVING SUM(TOV) = (
SELECT MAX(total_tov)
FROM (
SELECT SUM(TOV) AS total_tov, SEASON
FROM team_playoff_stats
GROUP BY SEASON, TEAM
) AS season_totals
WHERE season_totals.SEASON = team_playoff_stats.SEASON
)
ORDER BY SEASON ASC;
