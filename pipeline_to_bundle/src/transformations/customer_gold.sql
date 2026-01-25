USE CATALOG retail;
USE SCHEMA default;

CREATE OR REPLACE MATERIALIZED VIEW customer_gold
AS SELECT loyalty_tier,
          count(distinct customer_id) as customer_count
FROM customer_silver s
GROUP BY s.loyalty_tier