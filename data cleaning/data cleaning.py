import pandas as pd
import numpy as np
from sqlalchemy import create_engine
df=pd.read_csv(r"C:\Users\Aryan\OneDrive\Desktop\OmniCart_100K_Dataset\data cleaning\omnicart data copy.csv")
# print(df.head())

# fixing inconsistent data types
df["signup_date"]=pd.to_datetime(df["signup_date"],errors="coerce")
df["order_date"]=pd.to_datetime(df["order_date"],errors="coerce")
df["delivery_date"]=pd.to_datetime(df["delivery_date"],errors="coerce")
# print(df.dtypes)

# removing exact duplicates
df.drop_duplicates(inplace=True)
print(df.duplicated().sum())
print(df.duplicated(subset="order_id").sum())

# fixing capitalization problems 
df["city"]=df["city"].str.title()
# print(df["city"].unique())
df["order_status"]=df["order_status"].str.strip()
df["order_status"]=df["order_status"].str.title()
print(df["order_status"].unique())

#Flaging inconsistent values
df["quantity_issue"]=np.where(df["quantity"].gt(0),"Valid","Invalid")
df["discount_issue"]=np.where(df["discount_pct"].gt(1),"Invalid","Valid")

# fixing null values
df["city"]=df["city"].fillna("Unknown")
df["brand"]=df["brand"].fillna("Unknown Brand")
df["customer_segment"]=df["customer_segment"].fillna("Unknown Segment")
print(df.isnull().sum())

# creating new calculated colums 
df["calculated_gross_sales"]=df["unit_price"]*df["quantity"]
df["calculated_net_sales"]=(df["calculated_gross_sales"]*(1-(df["discount_pct"])))
df["calculated_profit="]=(df["calculated_net_sales"]-(df["unit_cost"]*df["quantity"]))

print("done")


# now connecting sql data base to python code
engine=create_engine("mysql+pymysql://root:aryan%40%40%4012@localhost:3306/omnicart_analytics")
try:
    with engine.connect() as conn:
        print("MySQL Connected Successfully!")
except Exception as e:
    print("Connection Failed:", e)

#now loading all data in mysql database
df.to_sql(
    name="orders",
    con=engine,
    if_exists="replace",
    index=False
) 
print("all data loaded sucessfully")