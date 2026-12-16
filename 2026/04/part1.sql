
-- barcode = $1
CREATE OR REPLACE FUNCTION barcode_pattern(VARCHAR)
    RETURNS VARCHAR LANGUAGE SQL
    AS $$
        -- LIKE syntax: % = zero, one, or more chars, _ = one char
        SELECT RPAD(REPLACE($1, '?', '_'), 8, '_')
        -- SELECT CONCAT(REPLACE($1, '?', '_'), '%') -- Considerably slower
    $$;

CREATE TEMPORARY TABLE day04_temp AS (
    WITH RECURSIVE elements(val) AS (
        SELECT unnest('{r,o,y,g,b,v}'::char[])
    ),
    permutations AS (
        SELECT
            val AS inst,
            1 AS depth
        FROM elements
        UNION ALL
        SELECT
            p.inst || e.val,
            p.depth + 1
        FROM permutations p
        CROSS JOIN elements e
        WHERE p.depth < 8
    )
    SELECT DISTINCT ON(result) inst, SUBSTRING(REPEAT(inst, 8), 0, 9) AS result
    FROM permutations
    ORDER BY result, LENGTH(inst)
);

SELECT COUNT(*) FROM day04_temp;

-- barcode = $1
CREATE OR REPLACE FUNCTION shortest_instruction(VARCHAR)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT MIN(LENGTH(inst)) FROM day04_temp WHERE result LIKE barcode_pattern($1)
    $$;

SELECT SUM(shortest_instruction(barcode)) FROM day04;

-- EXPLAIN ANALYZE SELECT SUM(shortest_instruction(barcode)) FROM (SELECT * FROM day04 LIMIT 3);
