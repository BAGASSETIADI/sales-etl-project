import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

customers = pd.read_csv(BASE_DIR / "data" / "customers.csv")
products = pd.read_csv(BASE_DIR / "data" / "products.csv")
sales = pd.read_csv(BASE_DIR / "data" / "sales.csv")

print("=" * 50)
print("DATA EXTRACTION")
print("=" * 50)

print(f"Customers : {customers.shape}")
print(f"Products  : {products.shape}")
print(f"Sales     : {sales.shape}")