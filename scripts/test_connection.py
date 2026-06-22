from sqlalchemy import create_engine

engine = create_engine(
    "mysql+pymysql://root:@localhost/sales_etl_project"
)

try:
    conn = engine.connect()
    print("SUCCESS: Connected to MySQL")
    conn.close()

except Exception as e:
    print("FAILED")
    print(e)