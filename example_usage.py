from user_data_handler import save_user_data_to_random_file, load_user_data_from_file

# Example 1: Basic usage with user data
print("=== Example 1: Basic Usage ===")
user_data = {
    "name": "Alice Smith",
    "email": "alice@example.com",
    "age": 28,
    "city": "San Francisco",
    "preferences": {
        "theme": "dark",
        "notifications": True
    }
}

filename = save_user_data_to_random_file(user_data)
print(f"Saved user data to: {filename}")

# Load and display the data
loaded_data = load_user_data_from_file(filename)
print(f"Loaded data: {loaded_data}")
print()

# Example 2: Using a different file extension
print("=== Example 2: Using .userdata extension ===")
custom_filename = save_user_data_to_random_file(user_data, file_extension=".userdata")
print(f"Saved user data to: {custom_filename}")

custom_loaded_data = load_user_data_from_file(custom_filename)
print(f"Loaded data: {custom_loaded_data}")
print()

# Example 3: Multiple users saved to different files
print("=== Example 3: Multiple Users ===")
users = [
    {"name": "Bob Johnson", "email": "bob@example.com", "age": 35, "department": "Engineering"},
    {"name": "Carol Davis", "email": "carol@example.com", "age": 29, "department": "Marketing"},
    {"name": "David Wilson", "email": "david@example.com", "age": 42, "department": "Sales"}
]

saved_files = []
for user in users:
    file_name = save_user_data_to_random_file(user)
    saved_files.append(file_name)
    print(f"Saved {user['name']} to {file_name}")

print(f"\nAll user data saved to {len(saved_files)} different files with random names")