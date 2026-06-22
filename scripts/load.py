import pandas as pd
from sqlalchemy import create_engine
from pathlib import Path

# =====================================
# PATH
# =====================================

BASE_DIR = Path(__file__).resolve().parent.parent

CLEAN_DIR = BASE_DIR / "cleaned_data"

# =====================================
# MYSQL CONNECTION
# =====================================

engine = create_engine(
    "mysql+pymysql://root:@localhost/sales_etl_project"
)

print("=" * 50)
print("LOAD DATA TO MYSQL")
print("=" * 50)

# =====================================
# LOAD CSV
# =====================================

customers = pd.read_csv(
    CLEAN_DIR / "customers_clean.csv"
)

products = pd.read_csv(
    CLEAN_DIR / "products_clean.csv"
)

sales = pd.read_csv(
    CLEAN_DIR / "sales_clean.csv"
)

# =====================================
# INSERT TO MYSQL
# =====================================

customers.to_sql(
    name="customers",
    con=engine,
    if_exists="replace",
    index=False
)

print("customers loaded")

products.to_sql(
    name="products",
    con=engine,
    if_exists="replace",
    index=False
)

print("products loaded")

sales.to_sql(
    name="sales",
    con=engine,
    if_exists="replace",
    index=False
)

print("sales loaded")

print("\nALL DATA LOADED SUCCESSFULLY")