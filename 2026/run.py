
import sys
import psycopg
from datetime import datetime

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
        query = query.strip()
        if len(query) == 0:
            continue
        
        before = datetime.now()
        cur.execute(query)
        delta = datetime.now() - before
        try:
            print(query.split()[0], 'took', delta)
            for row in cur.fetchall():
                print(row)
        except psycopg.ProgrammingError:
            pass

cur.close()
conn.close()
