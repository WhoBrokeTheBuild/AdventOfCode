
CREATE OR REPLACE AGGREGATE product(numeric) (
  sfunc = numeric_mul,
  stype = numeric
);

SELECT product(id) FROM (
    SELECT id, COUNT(*) as count
    FROM day01
    GROUP BY id
    ORDER BY count DESC
    LIMIT 3
)