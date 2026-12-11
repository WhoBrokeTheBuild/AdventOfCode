
CREATE OR REPLACE FUNCTION color_distance(CHAR, CHAR, VARCHAR)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT 
            CASE
                WHEN delta <= 0 THEN delta + 6
                ELSE delta
            END
            AS distance
        FROM (
            SELECT (position($2 IN $3) - position($1 IN $3)) AS delta
        )
    $$;

CREATE TEMPORARY TABLE day02_temp AS (SELECT * FROM day02);
INSERT INTO day02_temp (inst, index) VALUES ('r', 0);

SELECT SUM(color_distance(src.inst, dst.inst, 'roygbv'))
FROM (
    SELECT * FROM day02_temp ORDER BY index
) src
LEFT JOIN (
    SELECT * FROM day02
) dst
ON src.index = dst.index - 1
WHERE dst.inst IS NOT NULL;
