#!/usr/bin/env python3
"""
Python script to call a REST API using the requests library.
This script makes a GET request to a sample API and prints the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def make_api_call():
    """Make a REST API call to a sample API."""
    # Using JSONPlaceholder as a sample API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response JSON: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    random_filename = generate_random_filename()
    
    # Get the content of the current script
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write to the new random filename
    with open(random_filename, 'w') as output_file:
        output_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Making REST API call...")
    api_response = make_api_call()
    
    if api_response:
        print("\nSaving script to a randomly named file...")
        random_file = save_script_to_random_file()
        print(f"Successfully saved to {random_file}")