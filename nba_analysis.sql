-- Query 1: Top 10 Scorers by Total Points
SELECT player, team, pts, gp,
		ROUND(pts/gp,1) AS pts_per_game
FROM player_stats
ORDER BY pts DESC
LIMIT 10;


-- Query 2: Most Efficient Players (min 50 games)
SELECT player, team, eff, pts, reb, ast
FROM player_stats
WHERE gp >= 50
ORDER BY eff DESC
LIMIT 10;


-- Query 3: Best 3-Point Shooters (min 100 attempts)
SELECT player, fg3m, fg3a, fg3_pct
FROM player_stats
WHERE fg3a > 100
ORDER BY fg3_pct DESC
LIMIT 10;


-- Query 4: Team Scoring Totals Ranked
SELECT team,
	   COUNT(player) AS roster_size,
	   SUM(pts) AS total_team_pts,
	   ROUND(AVG(pts), 1) AS avg_pts_per_player
FROM player_stats
GROUP BY team
ORDER BY total_team_pts DESC;


-- Query 5: All-Around Players (Points + Rebounds + Assists)
SELECT player, team, pts, reb, ast,
	   ROUND((pts + reb + ast), 1) AS combined_contribution
FROM player_stats
WHERE gp >= 50
ORDER BY combined_contribution DESC
LIMIT 10;