-- Rank teams by playoff wins across multiple seasons 

SELECT 
Team,
ROUND(AVG(W),2) AS avg_playfoff_win,
RANK() OVER(ORDER BY AVG(W) DESC) AS team_rank
FROM team_playoffS
GROUP BY TEAM
ORDER BY avg_playfoff_win DESC;


