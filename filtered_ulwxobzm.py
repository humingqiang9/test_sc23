import pandas as pd

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 28, 32],
    'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Chicago'],
    'Salary': [50000, 60000, 75000, 55000, 70000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: Age > 28 and Salary >= 60000
filtered_df = df[(df['Age'] > 28) & (df['Salary'] >= 60000)]

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28 AND Salary >= 60000):")
print(filtered_df)
print("\nFiltered data saved to 'filtered_data.csv'")
