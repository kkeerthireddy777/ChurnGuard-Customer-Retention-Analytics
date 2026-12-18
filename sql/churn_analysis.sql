/*
Project: ChurnGuard - Customer Retention Analytics
Database: PostgreSQL
Table: public.customers
Dataset: IBM Telco Customer Churn

Objective:
Analyze customer churn patterns, identify customer
segments associated with higher churn, and quantify
monthly charges associated with churned customers.

Analysis:
1. Overall customer churn
2. Churn by customer characteristics
3. Service adoption and churn
4. Customer segmentation
5. Monthly charges and revenue exposure
6. Retention priorities
*/


-- =====================================================
-- 01. OVERALL CUSTOMER CHURN
-- =====================================================

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage

FROM public.customers;


-- =====================================================
-- 02. CHURN BY CONTRACT TYPE
-- =====================================================

SELECT
    contract,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY contract

ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- 03. CHURN BY TENURE GROUP
-- =====================================================

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END

ORDER BY
    MIN(tenure);


-- =====================================================
-- 04. CHURN BY PAYMENT METHOD
-- =====================================================

SELECT
    payment_method,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY payment_method

ORDER BY churn_rate_percentage DESC;

/*
BUSINESS INSIGHT:

Electronic check customers have the highest churn rate
at 45.29%.

Automatic credit card customers have the lowest churn
rate at 15.24%.

Recommendation:
Investigate billing experience and payment-related
friction among electronic check customers.

Limitation:
This is an observational association, not causal evidence.
*/


-- =====================================================
-- 05. MONTHLY CHARGES BY CHURN STATUS
-- =====================================================

SELECT
    churn,

    COUNT(*) AS customer_count,

    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges,

    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY monthly_charges)::NUMERIC,
        2
    ) AS median_monthly_charges,

    ROUND(MIN(monthly_charges), 2) AS minimum_monthly_charges,

    ROUND(MAX(monthly_charges), 2) AS maximum_monthly_charges

FROM public.customers

GROUP BY churn

ORDER BY churn;

/*
BUSINESS INSIGHT:

Churned customers pay an average of $74.44 per month,
compared with $61.27 among retained customers.

The median monthly charge is also higher among
churned customers: $79.65 versus $64.43.

Recommendation:
Investigate pricing, service bundles and perceived value
among higher-paying customer segments.

Limitation:
This is an observational comparison, not evidence
that higher prices directly cause customer churn.
*/



-- =====================================================
-- 06. CHURN BY INTERNET SERVICE
-- =====================================================

SELECT
    internet_service,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY internet_service

ORDER BY churn_rate_percentage DESC;

/*
BUSINESS INSIGHT:

Fiber optic customers have the highest churn rate
at 41.89%, compared with 18.96% for DSL customers.

Recommendation:
Investigate fiber service quality, pricing and
customer support experience.

Limitation:
This is an observational association.
*/



-- =====================================================
-- 07. CHURN BY TECHNICAL SUPPORT
-- =====================================================

SELECT
    tech_support,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY tech_support

ORDER BY churn_rate_percentage DESC;

/*
BUSINESS INSIGHT:

Customers without technical support have a churn rate
of 41.64%, compared with 15.17% among customers
with technical support.

Recommendation:
Investigate support accessibility and unresolved
technical issues.

Limitation:
This is an observational association, not causal evidence.
*/



-- =====================================================
-- 08. CHURN BY ONLINE SECURITY
-- =====================================================

SELECT
    online_security,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM public.customers

GROUP BY online_security

ORDER BY churn_rate_percentage DESC;

/*
BUSINESS INSIGHT:

Customers without online security have a churn rate
of 41.77%, compared with 14.61% among customers
with online security.

Recommendation:
Investigate additional service adoption and
customer engagement.

Limitation:
This is an observational association, not causal evidence.
*/



-- =====================================================
-- 09. SERVICE ADOPTION AND CUSTOMER CHURN
-- =====================================================

WITH customer_services AS (

    SELECT
        customer_id,
        churn,

        (
            CASE WHEN online_security = 'Yes' THEN 1 ELSE 0 END +
            CASE WHEN online_backup = 'Yes' THEN 1 ELSE 0 END +
            CASE WHEN device_protection = 'Yes' THEN 1 ELSE 0 END +
            CASE WHEN tech_support = 'Yes' THEN 1 ELSE 0 END +
            CASE WHEN streaming_tv = 'Yes' THEN 1 ELSE 0 END +
            CASE WHEN streaming_movies = 'Yes' THEN 1 ELSE 0 END
        ) AS additional_services_count

    FROM public.customers
)

SELECT
    additional_services_count,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customer_services

GROUP BY additional_services_count

ORDER BY additional_services_count;




-- =====================================================
-- 10. CUSTOMER SEGMENT RANKING
-- =====================================================

WITH segment_analysis AS (

    SELECT
        contract,

        CASE
            WHEN tenure <= 12 THEN '0-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 48 THEN '25-48 months'
            ELSE '49-72 months'
        END AS tenure_group,

        COUNT(*) AS total_customers,

        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) AS churned_customers,

        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*) AS churn_rate

    FROM public.customers

    GROUP BY
        contract,
        CASE
            WHEN tenure <= 12 THEN '0-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 48 THEN '25-48 months'
            ELSE '49-72 months'
        END
),

ranked_segments AS (

    SELECT
        *,
        RANK() OVER (
            ORDER BY churn_rate DESC
        ) AS churn_risk_rank

    FROM segment_analysis
)

SELECT
    contract,
    tenure_group,
    total_customers,
    churned_customers,
    ROUND(churn_rate, 2) AS churn_rate_percentage,
    churn_risk_rank

FROM ranked_segments

ORDER BY churn_risk_rank;


/*
BUSINESS INSIGHT:

The highest churn rate is observed among month-to-month
customers with 0–12 months of tenure, at 51.35%.

Month-to-month customers have relatively high churn
across all tenure groups, while two-year contract
customers have substantially lower observed churn.

RECOMMENDATION:

Investigate targeted onboarding, customer support and
retention interventions for early-tenure month-to-month
customers.

LIMITATION:

These are observational results. Some smaller segments
have limited sample sizes, so their churn rates should
be interpreted cautiously.
*/


-- =====================================================
-- 11. MONTHLY CHARGES ASSOCIATED WITH CHURN
-- =====================================================

SELECT
    ROUND(
        SUM(monthly_charges) FILTER (
            WHERE churn = 'No'
        ),
        2
    ) AS retained_monthly_charges,

    ROUND(
        SUM(monthly_charges) FILTER (
            WHERE churn = 'Yes'
        ),
        2
    ) AS churned_monthly_charges,

    ROUND(
        SUM(monthly_charges),
        2
    ) AS total_monthly_charges,

    ROUND(
        100.0 * SUM(monthly_charges) FILTER (
            WHERE churn = 'Yes'
        ) / SUM(monthly_charges),
        2
    ) AS churned_revenue_percentage

FROM public.customers;

/*
BUSINESS INSIGHT:

Customers who churned account for $139,130.85 in
monthly charges, representing 30.50% of total
monthly charges in the dataset.

Churned customers represent 26.54% of the customer
base but account for 30.50% of monthly charges.

Recommendation:
Prioritize retention analysis using both customer
churn risk and financial exposure.

Limitation:
This represents monthly charges associated with
historical churned customers, not verified realized
or future revenue loss.
*/



-- =====================================================
-- 12. MONTHLY CHARGES BY CONTRACT TYPE
-- =====================================================

SELECT
    contract,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage,

    ROUND(
        SUM(monthly_charges) FILTER (
            WHERE churn = 'Yes'
        ),
        2
    ) AS churned_monthly_charges

FROM public.customers

GROUP BY contract

ORDER BY churned_monthly_charges DESC;

/*
BUSINESS INSIGHT:

Month-to-month customers account for approximately 86.9%
of the monthly charges associated with churned customers.

Their churn rate is 42.71%, substantially higher than
one-year (11.27%) and two-year (2.83%) contract customers.

RECOMMENDATION:

Prioritize further retention analysis of month-to-month
customers, particularly when combined with customer tenure
and monthly charges.

LIMITATION:

These figures represent historical monthly charges
associated with churned customers, not confirmed realized
revenue losses.
*/


-- =====================================================
-- 13. CHURN BY CONTRACT, TENURE AND CHARGE SEGMENT
-- =====================================================

WITH customer_segments AS (
    SELECT
        customer_id,
        contract,
        CASE
            WHEN tenure <= 12 THEN '0-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 48 THEN '25-48 months'
            ELSE '49-72 months'
        END AS tenure_group,
        CASE
            WHEN monthly_charges < 35 THEN 'Low'
            WHEN monthly_charges < 70 THEN 'Medium'
            WHEN monthly_charges < 90 THEN 'High'
            ELSE 'Very High'
        END AS charge_group,
        churn,
        monthly_charges
    FROM public.customers
)
SELECT
    contract,
    tenure_group,
    charge_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*),
        2
    ) AS churn_rate_percentage,
    ROUND(
        SUM(monthly_charges) FILTER (WHERE churn = 'Yes'),
        2
    ) AS churned_monthly_charges
FROM customer_segments
GROUP BY contract, tenure_group, charge_group
HAVING COUNT(*) >= 20
ORDER BY churn_rate_percentage DESC;

/*
BUSINESS INSIGHT:

The highest observed churn rate is 77.00% among
month-to-month customers with 0–12 months of tenure
and very high monthly charges.

Another important segment is month-to-month customers
with 0–12 months of tenure and high monthly charges.
This segment contains 647 customers, with a churn
rate of 66.62%.

These findings indicate that early-tenure,
month-to-month customers are an important group
for further retention investigation.

RECOMMENDATION:

Investigate targeted onboarding, customer support
and retention interventions for these customer segments.

LIMITATION:

These are observational associations, not causal findings.
Charge groups use fixed monthly charge thresholds:
$35, $70 and $90.
*/


-- =====================================================
-- 14. TOP CUSTOMER SEGMENTS BY CHURNED CUSTOMER COUNT
-- =====================================================

WITH customer_segments AS (
    SELECT
        contract,
        CASE
            WHEN tenure <= 12 THEN '0-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 48 THEN '25-48 months'
            ELSE '49-72 months'
        END AS tenure_group,
        CASE
            WHEN monthly_charges < 35 THEN 'Low'
            WHEN monthly_charges < 70 THEN 'Medium'
            WHEN monthly_charges < 90 THEN 'High'
            ELSE 'Very High'
        END AS charge_group,
        churn,
        monthly_charges
    FROM public.customers
)
SELECT
    contract,
    tenure_group,
    charge_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*),
        2
    ) AS churn_rate_percentage,
    COALESCE(
        ROUND(
            SUM(monthly_charges) FILTER (WHERE churn = 'Yes'),
            2
        ),
        0
    ) AS churned_monthly_charges
FROM customer_segments
GROUP BY contract, tenure_group, charge_group
HAVING COUNT(*) >= 20
ORDER BY churned_customers DESC
LIMIT 10;

/*
BUSINESS INSIGHT:

The largest churned customer segment is month-to-month
customers with 0–12 months of tenure and high monthly
charges. It contains 431 churned customers, with a
churn rate of 66.62%.

The four month-to-month charge groups within the first
12 months account for 1,024 churned customers.

RECOMMENDATION:

Investigate early-tenure month-to-month customers
across all charge levels, with additional attention
to high-charge segments.

ANALYTICAL NOTE:

The highest churn rate and the highest number of
churned customers identify different types of
retention priorities.
*/


-- =====================================================
-- 15. CHURN CONCENTRATION AND SEGMENT OVERLAP
-- =====================================================

SELECT
    COUNT(*) FILTER (WHERE churn = 'Yes') AS total_churned,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
          AND contract = 'Month-to-month'
    ) AS m2m_churned,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
              AND contract = 'Month-to-month'
        ) / NULLIF(
            COUNT(*) FILTER (WHERE churn = 'Yes'), 0
        ), 2
    ) AS m2m_share_of_churn,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
          AND tenure <= 12
    ) AS early_tenure_churned,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
              AND tenure <= 12
        ) / NULLIF(
            COUNT(*) FILTER (WHERE churn = 'Yes'), 0
        ), 2
    ) AS early_tenure_share_of_churn

FROM public.customers;

/*
BUSINESS INSIGHT:

Out of 1,869 churned customers:

- 1,655 (88.55%) were on month-to-month contracts.
- 1,037 (55.48%) had a tenure of 0–12 months.

RECOMMENDATION:

1. Investigate retention strategies for month-to-month customers.
2. Strengthen early customer lifecycle management.
3. Examine the intersection of contract type and tenure
   to identify overlapping high-priority customer segments.

LIMITATION:

These are descriptive findings from historical customer data.
They do not establish that contract type or tenure causes churn.
*/

-- =====================================================
-- 16. OVERLAP BETWEEN CONTRACT TYPE AND EARLY TENURE
-- =====================================================

SELECT
    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS total_churned,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
          AND contract = 'Month-to-month'
    ) AS m2m_churned,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
          AND tenure <= 12
    ) AS early_tenure_churned,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
          AND contract = 'Month-to-month'
          AND tenure <= 12
    ) AS m2m_early_tenure_churned,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE churn = 'Yes'
              AND contract = 'Month-to-month'
              AND tenure <= 12
        ) / COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ), 2
    ) AS overlap_percentage

FROM public.customers;

/*
BUSINESS INSIGHT:

Out of 1,869 churned customers:

- 1,655 (88.55%) were on month-to-month contracts.
- 1,037 (55.48%) had 0–12 months of tenure.
- 1,024 (54.79%) belonged to both groups.

RECOMMENDATION:

Month-to-month customers in their first 12 months
represent a major retention investigation priority.

Investigate onboarding experience, pricing perceptions,
service quality, billing issues and customer support
within this segment.

LIMITATION:

This is an observational finding. It does not establish
causality or predict the effectiveness of retention
interventions.
*/


