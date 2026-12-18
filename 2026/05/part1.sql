
-- state = state, button = button
CREATE OR REPLACE FUNCTION press_button(state VARCHAR, button VARCHAR)
    RETURNS VARCHAR LANGUAGE SQL
    AS $$
        SELECT result::VARCHAR
        FROM (
            SELECT
                CASE
                    WHEN POSITION('*'  IN button) > 0
                        THEN state::INTEGER * (RIGHT(button, 1)::INTEGER)

                    WHEN POSITION('/'  IN button) > 0
                        THEN state::INTEGER / (RIGHT(button, 1)::INTEGER)

                    WHEN POSITION('->' IN button) > 0
                        THEN REPLACE(state, LEFT(button, 1), RIGHT(button, 1))::INTEGER

                    WHEN button = 'oct'              
                        THEN to_oct(state::INTEGER)::INTEGER

                    WHEN button = 'bksp'             
                        THEN state::INTEGER / 10

                    ELSE
                        (state::INTEGER * 10) + button::INTEGER
                END
                AS result
        )
    $$;

CREATE OR REPLACE AGGREGATE press_buttons(VARCHAR) (
  sfunc = press_button,
  stype = VARCHAR,
  initcond = '0'
);

CREATE OR REPLACE FUNCTION press_buttons_array(sequence VARCHAR[])
    RETURNS INTEGER LANGUAGE SQL
    AS $$
        SELECT press_buttons(a)::INTEGER FROM (SELECT unnest(sequence) AS a)
    $$;

CREATE TEMPORARY TABLE day05_temp AS (
    WITH
        RECURSIVE elements(val) AS (
            SELECT button FROM day05
        ),
        permutations AS (
            SELECT
                array_append(NULL, val) AS sequence,
                1 AS depth
            FROM elements
            UNION ALL
            SELECT
                array_append(p.sequence, e.val),
                p.depth + 1
            FROM permutations p
            CROSS JOIN elements e
            WHERE p.depth < 3
        )
    SELECT DISTINCT ON(result) press_buttons_array(sequence) AS result, sequence FROM permutations
);

SELECT SUM(result) FROM day05_temp;