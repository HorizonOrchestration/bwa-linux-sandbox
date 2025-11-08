# IAM role for EC2 instance to access SSM
resource "aws_iam_role" "bwa_linux_sandbox_role" {
  name_prefix = "bwa-linux-sandbox-role-"
  description = "IAM role for BWA Linux sandbox instance SSM access - Managed by Terraform"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "bwa-linux-sandbox-role"
  }
}

# Attach AWS managed policy for SSM access
resource "aws_iam_role_policy_attachment" "bwa_linux_sandbox_ssm_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.bwa_linux_sandbox_role.name
}

# Create instance profile
resource "aws_iam_instance_profile" "bwa_linux_sandbox_profile" {
  name_prefix = "bwa-linux-sandbox-profile-"
  role        = aws_iam_role.bwa_linux_sandbox_role.name

  tags = {
    Name = "bwa-linux-sandbox-profile"
  }
}
