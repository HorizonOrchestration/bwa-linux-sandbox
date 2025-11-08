# Security group for the Linux sandbox instance
resource "aws_security_group" "bwa_linux_sandbox_sg" {
  name_prefix = "bwa-linux-sandbox-sg-"
  description = "Security group for BWA Linux sandbox instance - Managed by Terraform"
  vpc_id      = data.aws_vpc.default.id

  # SSH access
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [
      for ip in var.allowed_ssh_public_ips : "${ip}/32"
    ]
  }

  # Allow all outbound traffic
  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "bwa-linux-sandbox-sg"
  }
}

# EC2 instance for Linux sandbox
resource "aws_instance" "bwa_linux_sandbox" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = data.aws_subnet.default.id
  vpc_security_group_ids = [aws_security_group.bwa_linux_sandbox_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.bwa_linux_sandbox_profile.name

  # Enable detailed monitoring
  monitoring = false

  # Instance metadata options
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # User data script for initial setup
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y htop tree git curl wget
    echo "BWA Linux Sandbox instance initialized successfully" > /var/log/bwa-init.log
  EOF

  tags = {
    Name = "bwa-linux-sandbox-instance"
  }

  lifecycle {
    ignore_changes = [
      ami
    ]
  }
}

# Outputs for important instance information
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.bwa_linux_sandbox.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.bwa_linux_sandbox.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.bwa_linux_sandbox.public_dns
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.bwa_linux_sandbox.private_ip
}

output "security_group_id" {
  description = "ID of the security group attached to the instance"
  value       = aws_security_group.bwa_linux_sandbox_sg.id
}

output "ami_id" {
  description = "AMI ID used for the instance"
  value       = data.aws_ami.amazon_linux.id
}

output "instance_profile_name" {
  description = "Name of the IAM instance profile attached to the instance"
  value       = aws_iam_instance_profile.bwa_linux_sandbox_profile.name
}
