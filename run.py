import sqlite3, pathlib
db = sqlite3.connect(":memory:")
for f in ("schema.sql", "data.sql"):
    db.executescript(pathlib.Path(f).read_text())
for block in pathlib.Path("queries.sql").read_text().split("-- ")[1:]:
    title, sql = block.split("\n", 1)
    cur = db.execute(sql)
    print("\n" + title)
    print(" | ".join(d[0] for d in cur.description))
    for row in cur:
        print(" | ".join(map(str, row)))
