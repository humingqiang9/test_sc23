import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data for the bar plot
categories = ['A', 'B', 'C', 'D', 'E']
values = [random.randint(10, 100) for _ in range(len(categories))]

# Create the bar plot
fig, ax = plt.subplots(figsize=(10, 6))
bars = ax.bar(categories, values, color=['red', 'green', 'blue', 'orange', 'purple'])

# Add labels and title
ax.set_xlabel('Categories')
ax.set_ylabel('Values')
ax.set_title('Random Bar Plot')

# Add value labels on top of bars
for bar, value in zip(bars, values):
    ax.text(bar.get_x() + bar.get_width()/2, bar.get_height() + 1, str(value),
            ha='center', va='bottom')

# Display the plot
plt.tight_layout()
plt.show()

# Save the plot to a file
plt.savefig('bar_plot.png')
print("Bar plot saved as 'bar_plot.png'")
print("Categories:", categories)
print("Values:", values)