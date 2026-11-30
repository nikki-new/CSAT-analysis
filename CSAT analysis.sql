USE CSAT;

SELECT * FROM [dbo].[CSAT];

--	AGENT WITH GOOD CSAT AND FAST REPSONSE--

SELECT
agent_experience_months,
count (*) as total_tickets,
round( avg (CSAT_Score), 2) as avg_csat,
round( avg(first_response_minutes),2) as avg_first_response_minutes
from [dbo].[CSAT]
group by agent_experience_months
order by avg_csat desc;


-- SLA Breach and its CSAT impact--

select
sla_breached,
count (*) as total_tickets,
round(avg(CSAT_Score), 2) as avg_csat,
sum (refund_amount_inr) as total_amount_loss
from [dbo].[CSAT]
group by sla_breached;


--Business Problem: Which issue/category is receiving the highest number of 7-day repeat contacts?--

SELECT
    issue_category,
    COUNT(*) AS total_tickets,
    SUM(CAST(repeat_contact_within_7d AS INT)) AS repeat_tickets,
    ROUND(AVG(CAST(repeat_contact_within_7d AS FLOAT)) * 100, 2) AS repeat_rate_pct
FROM [dbo].[CSAT]
GROUP BY issue_category
ORDER BY repeat_rate_pct DESC;


-- Where is the most refund loss happening?--
select
issue_category,
count(*) as refund_tickets,
sum (refund_amount_inr) as total_refund_loss,
avg(CSAT_Score) as avg_csat
from [dbo].[CSAT]
where refund_amount_inr >0
group by issue_category
order by total_refund_loss desc;


