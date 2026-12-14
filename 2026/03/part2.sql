
-- x = $1, y = $2, dx = $3, dy = $4
CREATE OR REPLACE FUNCTION count_squares_at_offset(INTEGER, INTEGER, INTEGER, INTEGER)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT (COUNT(*) / 4)
        FROM day03
        WHERE 
            (x = $1           AND y = $2          ) OR
            (x = $1 + $3      AND y = $2 + $4     ) OR
            (x = $1 + $3 - $4 AND y = $2 + $3 + $4) OR
            (x = $1 - $4      AND y = $2 + $3     )
    $$;

-- x = $1, y = $2
CREATE FUNCTION count_squares(INTEGER, INTEGER)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT SUM(count_squares_at_offset($1, $2, x - $1, y - $2))
        FROM day03
        WHERE x > $1 AND y >= $2
    $$;

SELECT SUM(count_squares(x, y)) FROM day03;
