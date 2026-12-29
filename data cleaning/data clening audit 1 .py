import pandas as pd

df=pd.read_csv(r"C:\Users\Aryan\OneDrive\Desktop\OmniCart_100K_Dataset\data cleaning\omnicart data copy.csv")

# understanding dataset
print(df.info())
print(df.shape)
print(df.describe())
print(df.columns)
print(df.dtypes)

# checking null and exact duplicated values
print(df.isnull().sum())# null values found in customer segment, signup date, city, brand,return reson
print(df.duplicated().sum())#200 exact duplicate found

# capitalization cheacking
cols=["customer_segment","city","state","sales_channel","product_category","brand","payment_status","order_status","return_reason"]
for c in cols:
    print("-----------------------------------------")
    
    print(df[c].unique())
    
    print("-----------------------------------------")

# After this analysis we found that we need to fix the capitalization in city and order_statis colums

# cheking invalid numerical values
negative_cheack=["quantity","unit_price","discount_pct","gross_sales","net_sales","unit_cost","profit","shipping_fee","refund_amount"]
for n in negative_cheack:
    print("---------------------------")
    print(f"Minimum value in {n} is {df[n].min()}")
    print(f"maximum value in {n} is {df[n].max()}")
    print("---------------------------")
# this indicates that quantity ,discount and shipping colums value are inconsistent 



