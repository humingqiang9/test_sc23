#!/usr/bin/env python3

import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with a config prefix"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"config_{random_string}.txt"

# Configuration data
config_data = {
    'server_name': 'web-server-01',
    'port': 8080,
    'debug_mode': True,
    'max_connections': 1000,
    'db_host': 'localhost',
    'db_port': 5432,
    'db_name': 'myapp'
}

# Read the template and replace placeholders
with open('config.erb', 'r') as f:
    template_content = f.read()

# Simple template substitution (replacing ERB-style placeholders)
generated_config = template_content
for key, value in config_data.items():
    placeholder = f'<%= @{key} %>'
    generated_config = generated_config.replace(placeholder, str(value))

# Generate a random filename
random_filename = generate_random_filename()

# Write the generated configuration to the random filename
with open(random_filename, 'w') as f:
    f.write(generated_config)

print(f"Generated configuration file: {random_filename}")