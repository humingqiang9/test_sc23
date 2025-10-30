terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Define a random string for the output filename
resource "random_string" "filename" {
  length  = 10
  special = false
  upper   = false
}

# Define local value for public IP (in a real scenario, this would come from an actual resource)
locals {
  public_ip_address = var.public_ip_address
}

# Define output for public IP
output "public_ip" {
  description = "Public IP address"
  value       = local.public_ip_address
  # Sensitive to prevent showing in console
  sensitive   = true
}

# Define variable for public IP
variable "public_ip_address" {
  description = "Public IP address to output"
  type        = string
  default     = "1.2.3.4"  # Default for testing purposes
}

# Define output for the random filename
output "output_filename" {
  description = "Random filename for IP output"
  value       = "${random_string.filename.result}.txt"
}

# Create a local file resource to save the IP to the randomly named file
# This will be handled by the script instead of terraform resource to make it simpler