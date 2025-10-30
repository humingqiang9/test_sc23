import redis

# Connect to Redis (assumes Redis is running on localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, decode_responses=True)
    # Set a key-value pair
    r.set('my_key', 'my_value')
    print('Key-value pair set successfully in Redis')
    print(f'Value of my_key: {r.get("my_key")}')
except redis.ConnectionError:
    print('Could not connect to Redis. Please make sure Redis server is running.')
except Exception as e:
    print(f'An error occurred: {e}')
