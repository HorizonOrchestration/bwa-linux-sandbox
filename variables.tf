# Variables for instance configuration
variable "instance_type" {
  description = "EC2 instance type for the Linux sandbox"
  type        = string
  default     = "t3.micro"

  validation {
    condition = contains([
      "t3.micro", "t3.small", "t3.medium", "t3.large",
      "t2.micro", "t2.small", "t2.medium", "t2.large"
    ], var.instance_type)
    error_message = "Instance type must be a valid t2 or t3 instance type."
  }
}

variable "ami_name_pattern" {
  description = "AMI name pattern to search for"
  type        = string
  default     = "al2023-ami-*"
}

variable "key_name" {
  description = "Name of the AWS key pair for EC2 instance access"
  type        = string
  default     = "direct"
}

# Networking variables

variable "allowed_ssh_public_ips" {
  description = "List of allowed public IPs for SSH access"
  type        = list(string)
  default     = []
}
