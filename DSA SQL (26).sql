WITH year_moth_record AS( 
SELECT 
EXTRACT('YEAR' FROM call_date) as YEAR,
EXTRACT('MONTH' FROM call_date) as MONTH,
count(EXTRACT('MONTH' FROM call_date)) as current_call_count
FROM callers 
WHERE call_duration_secs > 300
GROUP BY EXTRACT('MONTH' FROM call_date),EXTRACT('YEAR' FROM call_date) 
ORDER BY YEAR, MONTH),

mom_record AS (SELECT 
*,
LAG(current_call_count) OVER(ORDER BY YEAR,MONTH) as previous_call_count,
round(100.0 * (current_call_count - LAG(current_call_count) OVER(ORDER BY YEAR,MONTH))/LAG(current_call_count) OVER(ORDER BY YEAR,MONTH),1) as long_calls_growth_pct
FROM year_moth_record)

SELECT
YEAR, MONTH, long_calls_growth_pct
FROM mom_record;


