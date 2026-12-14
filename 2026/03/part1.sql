
-- x = $1, y = $2, size = $3
CREATE OR REPLACE FUNCTION count_squares_of_size(INTEGER, INTEGER, INTEGER)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT (COUNT(*) / 4) -- 4 points make a square
        FROM day03
        WHERE 
            (x = $1      AND y = $2)      OR
            (x = $1 + $3 AND y = $2)      OR
            (x = $1      AND y = $2 + $3) OR
            (x = $1 + $3 AND y = $2 + $3)
    $$;

-- x = $1, y = $2
CREATE FUNCTION count_squares(INTEGER, INTEGER)
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT SUM(count_squares_of_size($1, $2, x - $1))
        FROM day03
        WHERE x > $1 AND y = $2
    $$;

SELECT SUM(count_squares(x, y)) FROM day03;
