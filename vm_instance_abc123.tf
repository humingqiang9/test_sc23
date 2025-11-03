# Terraform configuration for a virtual machine

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define AWS provider configuration
provider "aws" {
  region = var.aws_region
}

# Virtual Machine resource (AWS EC2 Instance)
resource "aws_instance" "vm_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type

  # Optional: Add key pair for SSH access
  key_name = var.key_name

  # Optional: Security group
  vpc_security_group_ids = var.security_group_ids

  # User data script to run on instance startup
  user_data = base64encode(<<EOF
#!/bin/bash
echo "Hello, World! Virtual Machine is running."
EOF
  )

  # Tags for identification
  tags = {
    Name = var.instance_name
    Environment = var.environment
  }

  # Ensure the instance is not terminated accidentally
  disable_api_termination = false
}

# Define input variables
variable "aws_region" {
  description = "AWS region for the instance"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "ID of the AMI to use for the instance"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
}

variable "instance_type" {
  description = "Type of the instance"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Name of the AWS key pair for SSH access"
  type        = string
  default     = ""
}

variable "security_group_ids" {
  description = "List of security group IDs for the instance"
  type        = list(string)
  default     = []
}

variable "instance_name" {
  description = "Name tag for the instance"
  type        = string
  default     = "my-vm-instance"
}

variable "environment" {
  description = "Environment tag for the instance"
  type        = string
  default     = "dev"
}

# Output the instance ID and public IP
output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.vm_instance.id
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = aws_instance.vm_instance.public_ip
}