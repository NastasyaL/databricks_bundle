USE CATALOG retail;
USE SCHEMA default;

CREATE STREAMING TABLE
    customer_silver
AS SELECT city,
          customer_id,
          email,
          first_name,
          last_name,
          loyalty_tier
FROM STREAM customers
WHERE city == 'London'