
import sys
import psycopg

conn = psycopg.connect('postgresql://postgres:postgres@localhost/advent')
cur = conn.cursor()

with open(sys.argv[1]) as file:
    sql = ''

    lines = file.readlines()
    for line in lines:
        if '--' in line:
            sql += line.split('--')[0]
        else:
            sql += line

    for query in sql.split(';'):
        cur.execute(query)
        try:
            for row in cur.fetchall():
                print(row)
        except psycopg.ProgrammingError:
            pass

cur.close()
conn.close()
