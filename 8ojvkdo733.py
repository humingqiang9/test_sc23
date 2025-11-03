#!/usr/bin/env python3
"""
A Python script that calls a REST API using the requests library.
This script fetches data from a public API and displays the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """
    Call a REST API and display the response.
    Using JSONPlaceholder API as an example public API.
    """
    try:
        # Using JSONPlaceholder, a free online REST API for testing
        url = "https://jsonplaceholder.typicode.com/posts/1"
        print(f"Calling REST API: {url}")
        
        # Make the GET request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print(f"Success! Status code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            print("Response data:")
            print(json.dumps(data, indent=2))
            
            # Generate a random filename
            random_filename = generate_random_filename()
            print(f"\nSaving this script to a randomly named file: {random_filename}")
            
            # Save this script to the randomly named file
            with open(__file__, 'r') as original_file:
                script_content = original_file.read()
            
            with open(f"/workspace/{random_filename}", 'w') as new_file:
                new_file.write(script_content)
            
            print(f"Script successfully saved as {random_filename} in /workspace directory")
            
        else:
            print(f"Error! Status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()