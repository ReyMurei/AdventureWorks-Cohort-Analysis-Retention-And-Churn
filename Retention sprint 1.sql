WITH cohort_data AS (
  SELECT
    user_pseudo_id,
    subscription_start,
    IFNULL(subscription_end, '2021-02-07') AS subscription_enddate,  -- Treat NULL as still active on analysis date
    DATE_TRUNC(subscription_start, WEEK(SUNDAY)) AS cohort_week
  FROM
    `turing_data_analytics.subscriptions`
  WHERE
    subscription_start <= '2021-02-07'  -- Up to the analysis date
),
weekly_retention AS (
  SELECT
    cohort_week,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 0 THEN user_pseudo_id END), 0) AS week_0,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 1 THEN user_pseudo_id END), 0) AS week_1,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 2 THEN user_pseudo_id END), 0) AS week_2,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 3 THEN user_pseudo_id END), 0) AS week_3,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 4 THEN user_pseudo_id END), 0) AS week_4,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 5 THEN user_pseudo_id END), 0) AS week_5,
    NULLIF(COUNT(DISTINCT CASE WHEN DATE_DIFF(subscription_enddate, subscription_start, WEEK) >= 6 THEN user_pseudo_id END), 0) AS week_6
  FROM
    cohort_data
  GROUP BY
    cohort_week
  ORDER BY
    cohort_week
)

SELECT * FROM weekly_retention;
