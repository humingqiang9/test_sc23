import requests
import json
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and display the results
    """
    try:
        # Example API call to JSONPlaceholder (a test API)
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            print("API call successful!")
            print("Data received:")
            print(json.dumps(data, indent=2))
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Save the API script to a randomly named .py file"""
    # Generate the content of the script
    script_content = '''import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the results
    """
    try:
        # Example API call to JSONPlaceholder (a test API)
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            print("API call successful!")
            print("Data received:")
            print(json.dumps(data, indent=2))
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_to_random_file()