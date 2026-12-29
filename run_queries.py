"""Load the five CSV files into SQLite, run every query and check the answers.

Put the dataset's CSV files in data/ first (see the README). Needs pandas.
"""
import sqlite3
import sys
from pathlib import Path

import pandas as pd

HERE = Path(__file__).parent
TABLES = ["patients", "doctors", "appointments", "treatments", "billing"]

missing = [t for t in TABLES if not (HERE / "data" / f"{t}.csv").exists()]
if missing:
    sys.exit("Missing from data/: " + ", ".join(f"{t}.csv" for t in missing) + ". See the README.")

con = sqlite3.connect(":memory:")
for t in TABLES:
    pd.read_csv(HERE / "data" / f"{t}.csv").to_sql(t, con, index=False)


def run(path):
    return pd.read_sql(path.read_text(), con)


print("The ten questions")
for path in sorted((HERE / "sql").glob("q*.sql")):
    print("\n" + path.read_text().splitlines()[0][3:])
    answer = run(path)
    print(answer.to_string(index=False))
    saved = HERE / "results" / f"{path.stem}.csv"
    if saved.exists():
        expected = pd.read_csv(saved)
        same = list(answer.columns) == list(expected.columns) and len(answer) == len(expected)
        for col in expected if same else []:
            a, b = answer[col], expected[col]
            same &= bool((a - b).abs().max() < 0.01) if pd.api.types.is_numeric_dtype(b) else list(a) == list(b)
        print("matches my saved result" if same else "DIFFERS from my saved result (the dataset may have changed)")

print("\n\nThe same ideas, wrong on purpose")
for path in sorted((HERE / "sql" / "wrong_on_purpose").glob("*.sql")):
    print("\n" + path.read_text().splitlines()[0][3:])
    print(run(path).to_string(index=False))

print("\n\nThe AI's versions")
for path in sorted((HERE / "sql" / "ai_versions").glob("*.sql")):
    print(f"  {path.stem}: ran, {len(run(path))} rows")
