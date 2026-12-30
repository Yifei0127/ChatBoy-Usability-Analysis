-- SQLite. Run through run.mjs, or import each CSV into its namesake table.
WITH t AS (
  SELECT sum(independent) AS independent, sum(attempts) AS attempts
  FROM tasks
), s AS (
  SELECT sum(CASE WHEN prompted_tasks=0 THEN sessions ELSE 0 END) AS unaided,
         sum(sessions) AS total, sum(prompted_tasks*sessions) AS prompted
  FROM sessions
)
SELECT independent, attempts, round(100.0*independent/attempts,1) AS task_pct,
       unaided, total, round(100.0*unaided/total,1) AS session_pct,
       attempts-independent=prompted AS counts_match
FROM t CROSS JOIN s;

WITH gaps AS (
  SELECT step, task, attempts-independent AS prompted, median_seconds FROM tasks
)
SELECT task, prompted, round(100.0*prompted/sum(prompted) OVER (),1) AS pct_of_prompts,
       median_seconds
FROM gaps ORDER BY prompted DESC, step;

SELECT item, n1+n2+n3+n4+n5 AS responses,
       round(1.0*(n1+2*n2+3*n3+4*n4+5*n5)/(n1+n2+n3+n4+n5),2) AS mean_score,
       n4+n5 AS rated_4_or_5
FROM ratings ORDER BY mean_score, item;
