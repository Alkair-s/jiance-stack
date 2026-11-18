#!/usr/bin/env bash
# Builds a tiny Python tool (csvpeek) with no README.
set -eu

mkdir -p csvpeek

cat > CLAUDE.md <<'MD'
# csvpeek

Prints a summary of a CSV file: row count, column names and the first few rows.
MD

cat > csvpeek/__init__.py <<'PY'
PY

cat > csvpeek/__main__.py <<'PY'
import argparse
import csv
import sys


def main(argv=None):
    parser = argparse.ArgumentParser(prog="csvpeek", description="Summarise a CSV file.")
    parser.add_argument("file", help="Path to the CSV file, or - for standard input.")
    parser.add_argument("-n", "--rows", type=int, default=5, help="Rows to show (default 5).")
    parser.add_argument("-d", "--delimiter", default=",", help="Field delimiter (default a comma).")
    args = parser.parse_args(argv)

    src = sys.stdin if args.file == "-" else open(args.file, newline="")
    reader = csv.reader(src, delimiter=args.delimiter)
    header = next(reader, None)
    if header is None:
        print("empty file")
        return 1
    rows = list(reader)
    print(f"rows: {len(rows)}")
    print("columns: " + ", ".join(header))
    for row in rows[: args.rows]:
        print(" | ".join(row))
    return 0


if __name__ == "__main__":
    sys.exit(main())
PY

cat > sample.csv <<'CSV'
name,city,score
Ana,Lisbon,9
Ben,Oslo,7
Caro,Lima,8
CSV
