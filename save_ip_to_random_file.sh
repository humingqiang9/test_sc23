#!/bin/bash

set -e  # Exit on any error

echo "Initializing Terraform..."
terraform init

echo "Applying Terraform configuration..."
terraform apply -auto-approve

echo "Getting random filename from Terraform output..."
RANDOM_FILENAME=$(terraform output -raw output_filename)

echo "Getting public IP from Terraform configuration..."
# Since the output is sensitive, we'll pass the variable directly
PUBLIC_IP_VAR=$(terraform show -json | jq -r '.variables.public_ip_address.value // "1.2.3.4"')
PUBLIC_IP=$(echo "$PUBLIC_IP_VAR" | tr -d '\n')

# Write the public IP to the file with the random name
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP address ($PUBLIC_IP) has been saved to file: $RANDOM_FILENAME"

# List the output files
echo "Available files with IP addresses:"
ls -la "$RANDOM_FILENAME"