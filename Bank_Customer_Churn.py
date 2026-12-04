import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# loading data 
df = pd.read_csv("C:/sonali/bank_Churn_Modelling.csv")

print(df.head())
print(df.info())

# finding null values 
print(df.isnull().sum())

# churn distribution 
sns.countplot(x='Exited',data=df)
plt.title("Churn Distribution")
plt.show() 

# churn by gender 
sns.countplot(x='Gender',hue='Exited',data=df)
plt.show()

# Churn by Geography 
sns.countplot(x='Geography',hue='Exited',data=df)
plt.show()

# Age Distribution 
sns.histplot(df['Age'],bins=20)
plt.show() 

# Age vs Churn 
sns.boxplot(x='Exited',y='Age',data=df)
plt.show()

# Balance vs Churn
sns.boxplot(x='Exited',y='Balance',data=df)
plt.show()

# Correlation Heatmap 
plt.figure(figsize=(10,6))

sns.heatmap(
df.corr(numeric_only=True),
annot=True,
cmap='coolwarm'
)

plt.show()

# Top Insights Python 
print(df.groupby('Gender')['Exited'].mean()*100)

print(df.groupby('Geography')['Exited'].mean()*100)

print(df.groupby('NumOfProducts')['Exited'].mean()*100)