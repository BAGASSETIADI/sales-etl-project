# scripts/transform.py

import pandas as pd
import numpy as np
from pathlib import Path

# =====================================
# SET PROJECT PATH
# =====================================

BASE_DIR = Path(__file__).resolve().parent.parent

DATA_DIR = BASE_DIR / "data"
CLEAN_DIR = BASE_DIR / "cleaned_data"

CLEAN_DIR.mkdir(exist_ok=True)

print("=" * 50)
print("DATA TRANSFORMATION")
print("=" * 50)

# =====================================
# LOAD DATA
# =====================================

customers = pd.read_csv(DATA_DIR / "customers.csv")
products = pd.read_csv(DATA_DIR / "products.csv")
sales = pd.read_csv(DATA_DIR / "sales.csv")

# =====================================
# DATA QUALITY CHECK
# =====================================

original_rows = len(sales)

duplicate_count = sales.duplicated().sum()

missing_quantity = sales["quantity"].isna().sum()

missing_price = sales["unit_price"].isna().sum()

invalid_customer = (
    ~sales["customer_id"].isin(
        customers["customer_id"]
    )
).sum()

invalid_product = (
    ~sales["product_id"].isin(
        products["product_id"]
    )
).sum()

negative_quantity = (
    sales["quantity"] < 0
).sum()

outlier_quantity = (
    sales["quantity"] > 20
).sum()

# =====================================
# REMOVE DUPLICATES
# =====================================

sales = sales.drop_duplicates()

# =====================================
# HANDLE MISSING QUANTITY
# =====================================

sales["quantity"] = sales["quantity"].fillna(1)

# =====================================
# HANDLE PRODUCT PRICE
# =====================================

median_price = products["price"].median()

products["price"] = products["price"].fillna(
    median_price
)

sales["unit_price"] = sales["unit_price"].fillna(
    median_price
)

# =====================================
# REMOVE NEGATIVE QUANTITY
# =====================================

sales = sales[
    sales["quantity"] > 0
]

# =====================================
# REMOVE OUTLIER
# =====================================

sales = sales[
    sales["quantity"] <= 20
]

# =====================================
# STANDARDIZE PAYMENT METHOD
# =====================================

sales["payment_method"] = (
    sales["payment_method"]
    .astype(str)
    .str.lower()
)

sales["payment_method"] = (
    sales["payment_method"]
    .replace({
        "ewallet": "E-Wallet",
        "e-wallet": "E-Wallet",
        "transfer": "Transfer",
        "credit card": "Credit Card",
        "cod": "COD"
    })
)

# =====================================
# STANDARDIZE CHANNEL
# =====================================

sales["channel"] = (
    sales["channel"]
    .astype(str)
    .str.lower()
)

sales["channel"] = (
    sales["channel"]
    .replace({
        "mobileapp": "Mobile App",
        "mobile app": "Mobile App",
        "website": "Website",
        "web": "Website",
        "marketplace": "Marketplace"
    })
)

# =====================================
# FIX DATE FORMAT
# =====================================

sales["order_date"] = pd.to_datetime(
    sales["order_date"],
    errors="coerce"
)

sales = sales.dropna(
    subset=["order_date"]
)

# =====================================
# HANDLE CUSTOMER SEGMENT
# =====================================

customers["customer_segment"] = (
    customers["customer_segment"]
    .fillna("Bronze")
)

# =====================================
# REFERENTIAL INTEGRITY
# =====================================

sales = sales[
    sales["customer_id"].isin(
        customers["customer_id"]
    )
]

sales = sales[
    sales["product_id"].isin(
        products["product_id"]
    )
]

# =====================================
# CREATE REVENUE COLUMN
# =====================================

sales["revenue"] = (
    sales["quantity"]
    * sales["unit_price"]
)

# =====================================
# SAVE CLEAN DATA
# =====================================

customers.to_csv(
    CLEAN_DIR / "customers_clean.csv",
    index=False
)

products.to_csv(
    CLEAN_DIR / "products_clean.csv",
    index=False
)

sales.to_csv(
    CLEAN_DIR / "sales_clean.csv",
    index=False
)

# =====================================
# REPORT
# =====================================

final_rows = len(sales)

report = f"""
====================================
DATA QUALITY REPORT
====================================

Original Rows       : {original_rows:,}
Duplicate Records   : {duplicate_count:,}
Missing Quantity    : {missing_quantity:,}
Missing Price       : {missing_price:,}
Invalid Customer ID : {invalid_customer:,}
Invalid Product ID  : {invalid_product:,}
Negative Quantity   : {negative_quantity:,}
Outlier Quantity    : {outlier_quantity:,}

Final Rows          : {final_rows:,}

====================================
"""

print(report)

with open(
    CLEAN_DIR / "data_quality_report.txt",
    "w",
    encoding="utf-8"
) as f:
    f.write(report)

print("Transformation Complete!")

print("\nFiles Created:")
print("- customers_clean.csv")
print("- products_clean.csv")
print("- sales_clean.csv")
print("- data_quality_report.txt")