import pandas as pd 
import matplotlib.pyplot as plt 
import seaborn as sns 
import numpy as np 

df = pd.read_csv("../Data/raw/retail_sales_dataset.csv")
# print(df.head()) 

sales_df=df.copy()
print(sales_df.head())

print(sales_df.tail()) 

print(sales_df.shape)

print(sales_df.columns)

print(sales_df.dtypes)

print(sales_df.info())
print(sales_df["transaction_date"].dtype) 

#changing the data type 
sales_df['transaction_date']=pd.to_datetime(sales_df['transaction_date'])
print(sales_df["transaction_date"].dtype)

print(sales_df.describe())

#data cleaning 
print(sales_df.isnull().sum()) 

print(sales_df.duplicated().sum()) 

print(sales_df['category'].unique())
print(sales_df['sales_channel'].unique())
print(sales_df['payment_method'].unique())
print(sales_df['customer_segment'].unique())
print(sales_df['region'].unique())

print(sales_df.nunique()) 

sales_df.columns = (
    sales_df.columns
            .str.lower()
            .str.strip()
            .str.replace(" ", "_")
)
print(sales_df.columns)

#features 
sales_df['year']=sales_df['transaction_date'].dt.year 
sales_df['month']=sales_df['transaction_date'].dt.month
sales_df['date']=sales_df['transaction_date'].dt.date  
sales_df['month_name']=sales_df['transaction_date'].dt.month.name
sales_df['quarter']=sales_df['transaction_date'].dt.quarter
sales_df["day_name"] = sales_df["transaction_date"].dt.day_name()
sales_df["week"] = sales_df["transaction_date"].dt.isocalendar().week
sales_df["is_weekend"] = sales_df["day_name"].isin(
    ["Saturday", "Sunday"]
)
 
sales_df.boxplot(column='sales_amount',color='red')
plt.show() 

# Q1=sales_df['sales_amount'].quantile(0.25)
# Q3=sales_df['sales_amount'].quantile(0.75)

# IQR=Q3-Q1 
# lower_bound=Q1-(1.5*IQR)
# upper_bound=Q3-(1.5*IQR)


# print('Q1:',Q1)
# print('Q2:',Q3)
# print('LowerBound:',lower_bound)
# print('upperBound:',upper_bound)

# outliers=sales_df[ (sales_df['sales_amount']<lower_bound)|
#                     (sales_df['sales_amount']>upper_bound)
# ]

# print('Number of outliers:',len(outliers))
# print(outliers.head())   

# outlier_percentage = (len(outliers) / len(sales_df)) * 100

# print(f"Outlier Percentage: {outlier_percentage:.2f}%")


print(sales_df.info())

print(sales_df.describe())

print(sales_df.head())

sales_df.to_csv("../Data/processed/clean_retail_sales.csv",index=False)
print('Data has been cleaned and processed')
