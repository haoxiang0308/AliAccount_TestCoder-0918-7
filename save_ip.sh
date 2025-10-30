#!/bin/bash

# Initialize Terraform
terraform init

# Get the public IP from Terraform output
PUBLIC_IP=$(terraform output -raw public_ip)

# Generate a random filename
RANDOM_FILENAME=$(mktemp --suffix=.txt)

# Save the IP to the random filename
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP saved to: $RANDOM_FILENAME"
echo "IP Address: $PUBLIC_IP"