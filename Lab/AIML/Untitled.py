#!/usr/bin/env python
# coding: utf-8

# In[14]:


import pandas as pd
import numpy as np
import seaborn as sns
import matplotlib.pyplot as plt
get_ipython().run_line_magic('matplotlib', 'inline')
sns.set(color_codes=True)


# In[17]:


df = pd.read_csv("C:\\Users\\IT24103026\\Downloads\\Lab Sheet 03\\Lab Sheet 03\\cars_data.csv")


# In[18]:


display(df.head())


# In[19]:


display(df.tail())


# In[20]:


df.dtypes


# In[21]:


df = df.drop(['Engine Fuel Type',"Market Category","Vehicle Style","Popularity","Number of Doors","Vehicle Size"],axis=1)


# In[22]:


df = df.rename(columns={"Engine HP":"HP","Engine Cylinders":"Total Cylinders",
                       "Transmission Type" : "Mechanism",
                       "Driven_wheels" : "Driven mode","highway MPG" : "MPG-H",
                       "city mpg" : "MPG-C","MSRP" :"Price"})
df.head(5)


# In[23]:


df.shape


# In[24]:


df.count()


# In[25]:


duplicate_rows_df = df[df.duplicated()]
print("number of duplicate rows:", duplicate_rows_df.shape)


# In[27]:


df = df.drop_duplicates()
df.head(5)


# In[ ]:


print(df.isnull().sum())


# In[28]:


df = df.dropna()
df.count()


# In[29]:


sns.boxplot(x=df['Price'])
plt.show()


# In[30]:


sns.boxplot(x=df['HP'])
plt.show()


# In[31]:


sns.boxplot(x=df['Total Cylinders'])
plt.show()


# In[35]:


numeric_cols = df.select_dtypes(include='number').columns
Q1 = df[numeric_cols].quantile(0.25)
Q3 = df[numeric_cols].quantile(0.75)
IQR = Q3 - Q1
condition = ~((df[numeric_cols] < (Q1 - 1.5 * IQR)) | (df[numeric_cols] > (Q3 + 1.5 * IQR))).any(axis=1)
df_cleaned = df[condition]
print(df_cleaned.shape)


# In[36]:


fig, ax = plt.subplots(figsize=(10,6))
ax.scatter(df['HP'], df['Price'])
ax.set_xlabel('HP')
ax.set_ylabel('Price')
plt.show()


# In[37]:


df.Make.value_counts().nlargest(40).plot(kind='bar', figsize=(10,5))
plt.title("Number of cars Vs Make")
plt.ylabel('Number of cars')
plt.xlabel('Make')
plt.show()


# In[38]:


# First, filter only numeric columns for correlation
numeric_df = df.select_dtypes(include=['float64', 'int64'])

plt.figure(figsize=(10,5))
c = numeric_df.corr()  # Calculate correlation only on numeric columns
sns.heatmap(c, cmap="BrBG", annot=True)

# Uncomment to display the plot
plt.show()


# In[39]:


# Program to print all the column name of the dataframe

print(list(df.columns))


# In[40]:


df.info()


# In[41]:


df.describe()


# In[42]:


df.fillna(df['Age'].mean(), inplace=True)


# In[ ]:




