import pandas as pd

df = pd.read_csv("old file.csv")


# print(df.head(10))

# print(df.tail(2))

# print(df.shape)

# print(df.info())

# print(df.describe())

# print(df.columns) 

# print(df.dtypes)

# print(df["Sales"].sum())
# print(df["Sales"].mean())
# print(df["Sales"].max())
# print(df["Sales"].min())
# print(df["Sales"].count())


# print(df["Product Name"])
# print(df[['Product Name', 'Sales', 'Profit']])
# print(df.loc[0])
# print(df.loc[0:4])
# print(df.loc[df["Sales"] > 10000])
# print(df.loc[df["Category"] =="Technology"])
# print(df.loc[df["Profit"] > 1000])
# print(df.loc[df["Sales"]>10000 , "Product Name"])
# print(df.loc[df["Profit"]>5000, ["Product Name" , "Sales"]])
# print(df.loc[(df["Sales"]>10000) & (df["Category"]=="Technology") , ["Product Name" , "Sales" ,"Profit"]])

# print(df.sort_values("Sales", ascending=True))
# print(df.sort_values("Sales", ascending=False))
# print(df.sort_values("Sales", ascending=False).head(10))
# print(df.sort_values("Sales", ascending=True).head(10))
# print(df[["Product Name" , "Sales" , "Profit"]].sort_values("Profit" , ascending=False))
# print(df.sort_values("Sales", ascending=False)[["Product Name", "Sales"]].head(5))
# technology = df.loc[df["Category"]=="Technology"]
# print(technology.sort_values("Sales", ascending=False)[["Product Name" , "Sales"]].head(10))
# furniture = df.loc[df["Category"] == "Furniture"]
# print(furniture.sort_values("Sales", ascending=False)[["Product Name" , "Sales"]].head(10))

# print(df.groupby("Region")["Sales"].sum())
# print(df.groupby("Region")["Profit"].sum())
# print(df.groupby("Category")["Sales"].sum())
# print(df.groupby("Category")["Sales"].mean())
# print(df.groupby('Sub-Category')["Profit"].sum())
# print(df.groupby("Segment")["Sales"].sum())
# print(df.groupby("Region")[["Profit", "Sales"]].sum())
# print(df.groupby("Region")["Sales"].sum().sort_values(ascending=False))


# print(df.groupby("Region").agg({"Sales":["sum","mean" ]}))
# print(df.groupby("Category").agg({"Sales":["sum"],"Profit":["sum"]}))
# print(df.groupby("Segment").agg({"Sales":["sum"],"Profit":["sum","mean"]}))
# print(df.groupby("Sub-Category").agg({"Sales":["sum"],"Profit":["sum"]}))
# summary = df.groupby("Region").agg({"Sales":["sum","mean"],"Profit":["sum"]})
# print(summary.sort_values(("Sales","sum"), ascending=False))



# print(df.isnull().sum())
# print(df.isnull().sum().sum())
# print(df.shape)


# print(df[df.isnull().any(axis=1)])



# print(df["Order ID"].tail())
# print(df["Order ID"].dtype)

# print(df.loc[df["Order ID"] == "9994"].T)
# print(df.tail(3))
# print(df.iloc[9994])
# print(df.tail(1).to_string())


# df = df.loc[df["Order ID"] != "9994" ]

# print(df.shape)
# print(df.isnull().sum().sum())
# print(df.duplicated().sum())
# print(df.dtypes)

# df["Order Date"]=pd.to_datetime(df["Order Date"])
# df["Ship Date"]=pd.to_datetime(df["Ship Date"])

# print(df[["Order Date", "Ship Date"]].dtypes)

# df["Order year"] = df["Order Date"].dt.year
# df["Order month"] = df["Order Date"].dt.month

# print(df[["Order Date", "Order year", "Order month"]].head())

# monthly_sales = df.groupby(["Order year", "Order month"])["Sales"].sum()
# print(monthly_sales.sort_values(ascending=False).head(5))

# yearly_sales = df.groupby("Order year")["Sales"].sum()
# print(yearly_sales.sort_values(ascending=False).head(5))

# yoy_growth = yearly_sales.pct_change() * 100
# print(yoy_growth.round(2))

# category_performance = df.groupby("Category")[["Sales","Profit"]].sum()
# print(category_performance.sort_values("Sales", ascending=False))


# category_performance["Profit Margin %"] = (category_performance["Profit"] / category_performance["Sales"]) * 100
# print(category_performance.round(2))


# furniture_analysis= df.loc[df["Category"]=="Furniture"].groupby("Sub-Category")[["Sales","Profit"]].sum()
# furniture_analysis["Profit Margin %"] = (furniture_analysis["Profit"] / furniture_analysis["Sales"]*100)
# print(furniture_analysis.sort_values("Sales", ascending=False))


# tables = df.loc[df["Sub-Category"]=="Tables"]
# print(tables.groupby("Discount").agg({"Sales":"sum","Profit":"sum"}).sort_values("Profit"))
# print(
#     tables.groupby("Product Name").agg({
#         "Sales": "sum",
#         "Profit": "sum",
#         "Discount": "mean"
#     }).sort_values("Profit").head(10)
# )


# top_losses = (
#     tables.groupby("Product Name")
#     .agg({
#         "Sales": "sum",
#         "Profit": "sum",
#         "Discount": "mean"
#     })
#     .sort_values("Profit")
#     .head(10)
# )

# top_losses = top_losses.round(2)

# print(top_losses)


# df["Order Date"] = pd.to_datetime(df["Order Date"])
# df["Order Month"] = df["Order Date"].dtzmonth

# import matplotlib.pyplot as plt  
# monthly_sales = df.groupby("Order Month")["Sales"].sum()

# monthly_sales.plot(kind="bar")
# plt.title("Monthly Sales")
# plt.xlabel("Month")
# plt.ylabel("Total Sales")
# plt.tight_layout()
# plt.show()


# df["Order Year"] = df["Order Date"].dt.year
# df["Order Month"] = df["Order Date"].dt.month
# sales_trend = df.groupby(["Order Year", "Order Month"])["Sales"].sum().unstack()
# sales_trend.T.plot(kind="line", marker="o")
# plt.title("Monthly Sales Trend by Year")
# plt.xlabel("Month")
# plt.ylabel("Total Sales")
# plt.xticks(range(1, 13))
# plt.legend(title="Year")
# plt.tight_layout()
# plt.show()


# category_performance = df.groupby("Category")[["Sales", "Profit"]].sum()

# category_performance.to_csv("category_performance.csv")

# print("Report exported successfully!")


# print(df[["Sales", "Profit","Discount" , "Quantity"]].describe().round(2))

# top_sales =df.sort_values("Sales",ascending=False).head(10)
# print(top_sales[["Order ID", "Product Name", "Sales", "Profit"]])


# loss_products = df.groupby("Product Name").agg({
#     "Sales": "sum",
#     "Profit": "sum"
# })

# loss_products = loss_products.sort_values(
#     "Profit", ascending=True
# )

# print(loss_products.head(10).round(2))



# loss_products = df.groupby("Product Name").agg({
#     "Sales": "sum",
#     "Profit": "sum",
#     "Discount": "mean",
#     "Quantity": "sum"
# })

# loss_products = loss_products.sort_values(
#     "Profit", ascending=True
# )

# print(loss_products.head(10).round(2))

# discount_analysis = df.groupby("Discount").agg({
#     "Sales": "sum",
#     "Profit": "sum",
#     "Order ID": "count"
# })

# discount_analysis.columns = [
#     "Total Sales",
#     "Total Profit",
#     "Record Count"
# ]

# print(discount_analysis.sort_index().round(2))
# discount_analysis["Profit Margin %"] = (
#     discount_analysis["Total Profit"]
#     / discount_analysis["Total Sales"]
# ) * 100

# print(
#     discount_analysis[
#         ["Total Sales", "Total Profit", "Profit Margin %"]
#     ].round(2)
# )




# import matplotlib.pyplot as plt

# discount_analysis["Profit Margin %"].plot(
#     kind="bar",
#     figsize=(9, 5)
# )

# plt.title("Profit Margin by Discount Level")
# plt.xlabel("Discount")
# plt.ylabel("Profit Margin (%)")
# plt.axhline(y=0, linestyle="--")
# plt.tight_layout()
# plt.show()



# category_discount = df.groupby(
#     ["Category", "Discount"]
# ).agg({
#     "Sales": "sum",
#     "Profit": "sum"
# })

# category_discount["Profit Margin %"] = (
#     category_discount["Profit"]
#     / category_discount["Sales"]
# ) * 100

# print(category_discount.round(2))


# margin_pivot = category_discount["Profit Margin %"].unstack(
#     level="Category"
# )

# margin_pivot.plot(
#     kind="bar",
#     figsize=(11, 6)
# )

# plt.title("Profit Margin by Category and Discount")
# plt.xlabel("Discount Level")
# plt.ylabel("Profit Margin (%)")
# plt.axhline(y=0, linestyle="--")
# plt.legend(title="Category")
# plt.tight_layout()
# plt.show()


# subcategory_analysis = df.groupby("Sub-Category").agg({
#     "Sales": "sum",
#     "Profit": "sum",
#     "Quantity": "sum"
# })

# subcategory_analysis["Profit Margin %"] = (
#     subcategory_analysis["Profit"]
#     / subcategory_analysis["Sales"]
# ) * 100

# print(
#     subcategory_analysis
#     .sort_values("Profit", ascending=False)
#     .round(2)
# )





import pandas as pd
import matplotlib.pyplot as plt

# Calculate sales and profit by category
result = df.groupby('Category')[['Sales', 'Profit']].sum()

# Calculate profit margin
result['Profit Margin'] = (result['Profit'] / result['Sales']) * 100

# Create bar chart
plt.figure(figsize=(8, 5))
plt.bar(result.index, result['Profit Margin'])

# Add chart title and labels
plt.title('Profit Margin by Category')
plt.xlabel('Category')
plt.ylabel('Profit Margin (%)')
plt.tight_layout()
plt.show()


    






























































