"""Regenerate SQL/07-PostgresSample.sql from the public course sample. No database access.

Run python tests/postgres_seed.py --check from VisualStudio to check for drift.
"""
import argparse
import re
from pathlib import Path

SQL = Path(__file__).resolve().parents[1] / "VinhLanguages" / "SQL"
COUNTS = {"tb_Menu": 9, "tb_Category": 16, "tb_Teacher": 24, "tb_Course": 100,
          "tb_CourseImage": 200, "tb_Class": 287, "tb_Blog": 3, "tb_Review": 3, "tb_Question": 288}


def convert(source):
    literals = []

    def store(match):
        literals.append(match[0][1:])  # N'...' is already a correctly escaped PostgreSQL string.
        return "$" + str(len(literals) - 1)

    # Remove text before processing the small set of date expressions in 02-Sample.sql.
    data = re.sub(r"N'(?:[^']|'')*'", store, source)
    data = re.sub(r"DATEADD\(day,(\d+)\+\(([0-6])-DATEDIFF\(day,0,DATEADD\(day,\1,@today\)\)%7\+7\)%7,@today\)",
                  r"Start_\1_\2", data)
    data = re.sub(r"DATEADD\(day,(\d+),Start_(\d+)_(\d+)\)", r"Start_\2_\3_\1", data)
    data = re.sub(r"DATEADD\(day,(-?\d+),@today\)", r"Day_\1", data)

    def value(column, token):
        if column in ("IsActive", "IsFeatured"):
            return {"0": "FALSE", "1": "TRUE"}[token]
        if re.fullmatch(r"\$\d+", token):
            return literals[int(token[1:])]
        if re.fullmatch(r"\d+|NULL", token):
            return token
        if date := re.fullmatch(r"Day_(-?\d+)", token):
            return f"CURRENT_DATE + ({date[1]})"
        if date := re.fullmatch(r"Start_(\d+)_([0-6])(?:_(\d+))?", token):
            # SQL Server starts counting on Monday 1900-01-01. ISO weekdays start at 1.
            offset, weekday, extra = date.groups()
            day = f"(CURRENT_DATE + {offset})"
            start = f"{day} + ({8 + int(weekday)} - EXTRACT(ISODOW FROM {day})::int) % 7"
            return start + (f" + {extra}" if extra else "")
        raise ValueError(f"Unexpected sample expression for {column}: {token}")

    statements = ["-- Generated from SQL/02-Sample.sql by tests/postgres_seed.py. Do not edit.",
                  "SET LOCAL TIME ZONE 'Asia/Ho_Chi_Minh';",
                  "SET LOCAL standard_conforming_strings = on;"]
    found = {}
    for table, names, body in re.findall(r"INSERT INTO dbo\.(\w+) \(([^)]+)\) VALUES\s*([^;]+);", data):
        if table == "tb_Account":
            continue  # The production Admin is created by ASP.NET Identity.
        if table not in COUNTS or table in found or not re.fullmatch(r"\[\w+\](,\[\w+\])*", names):
            raise ValueError(f"Unexpected table or column list: {table}")
        columns = re.findall(r"\[(\w+)\]", names)
        target = f'vinh_mvc."{table}"'
        fields = ", ".join(f'"{name}"' for name in columns)
        rows = []
        for row in body.split(",\n"):
            cells = row.removeprefix("(").removesuffix(")").split(",")
            rows.append("(" + ",".join(value(col, cell) for col, cell in zip(columns, cells, strict=True)) + ")")
        statements.append(f"INSERT INTO {target} ({fields}) VALUES\n" + ",\n".join(rows) + ";")
        found[table] = len(rows)
        if "Id" in columns:
            # PostgreSQL identity sequences do not advance when the ID is supplied explicitly.
            statements.append(f"""SELECT setval(pg_get_serial_sequence('{target}', 'Id'), MAX("Id")) FROM {target};""")
    if found != COUNTS:
        raise ValueError(f"Check public sample counts before regenerating: {found}")
    return "\n\n".join(statements) + "\n"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    result = convert((SQL / "02-Sample.sql").read_text(encoding="utf-8-sig"))
    file = SQL / "07-PostgresSample.sql"
    if args.check:
        if file.read_text(encoding="utf-8") != result:
            raise SystemExit("PostgreSQL seed differs. Run python tests/postgres_seed.py")
    else:
        file.write_text(result, encoding="utf-8", newline="\n")
    print(f"Public PostgreSQL sample OK: {sum(COUNTS.values())} rows in {len(COUNTS)} tables.")
