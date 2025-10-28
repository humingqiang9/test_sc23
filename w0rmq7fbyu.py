import requests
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
