import json
import random
import string
from typing import Dict, Any

def save_user_data_to_random_file(user_data: Dict[str, Any], file_extension: str = ".json") -> str:
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_data (dict): Dictionary containing user information
        file_extension (str): File extension for the output file (default is .json)
    
    Returns:
        str: The name of the file that was created
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    full_filename = f"{random_filename}{file_extension}"
    
    # Manipulate the dictionary (example: add a timestamp)
    import datetime
    manipulated_data = user_data.copy()  # Create a copy to avoid modifying the original
    manipulated_data['saved_at'] = datetime.datetime.now().isoformat()
    
    # Save the manipulated dictionary to the randomly named file
    with open(full_filename, 'w', encoding='utf-8') as file:
        json.dump(manipulated_data, file, indent=2, ensure_ascii=False)
    
    return full_filename

def load_user_data_from_file(filename: str) -> Dict[str, Any]:
    """
    Loads user data from a JSON file.
    
    Args:
        filename (str): Name of the file to load
    
    Returns:
        dict: The loaded user data
    """
    with open(filename, 'r', encoding='utf-8') as file:
        return json.load(file)

# Example usage
if __name__ == "__main__":
    # Sample user data
    user_info = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save user data to a file with random name
    saved_filename = save_user_data_to_random_file(user_info)
    print(f"User data saved to: {saved_filename}")
    
    # Load and display the saved data
    loaded_data = load_user_data_from_file(saved_filename)
    print("Loaded data:", loaded_data)