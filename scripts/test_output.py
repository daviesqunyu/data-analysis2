"""
DV Tech - Basic Python CLI commands to test output.
Run from project root:  python scripts/test_output.py
Or run individual lines in a Python shell.
"""

import sys
import os

# --- 1. Print (basic output)
print("Hello from DV Tech")
print("Revenue:", 53640000, "KES")

# --- 2. Read and print a file (e.g. CSV)
def test_read_csv(path):
    """Print first 5 lines of a CSV."""
    with open(path, "r", encoding="utf-8") as f:
        for i, line in enumerate(f):
            if i >= 5:
                break
            print(line.rstrip())

# --- 3. Count lines in a file
def count_lines(path):
    with open(path, "r", encoding="utf-8") as f:
        return sum(1 for _ in f)

# --- 4. List directory
def list_dir(path="."):
    for name in os.listdir(path):
        print(name)

if __name__ == "__main__":
    print("\n--- Testing CSV read (data/regions.csv) ---")
    base = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    regions_path = os.path.join(base, "data", "regions.csv")
    if os.path.exists(regions_path):
        test_read_csv(regions_path)
    else:
        print("File not found:", regions_path)

    print("\n--- Line count: data/sales_sample.csv ---")
    sales_path = os.path.join(base, "data", "sales_sample.csv")
    if os.path.exists(sales_path):
        print("Lines:", count_lines(sales_path))

    print("\n--- List project root ---")
    list_dir(base)

    print("\n--- Done ---")
