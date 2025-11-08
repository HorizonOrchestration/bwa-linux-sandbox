# bwa-linux-sandbox

## Overview

Project to deliver a Linux instance AWS sandbox.

## Getting Started

### Prerequisites

Before you begin, ensure you have the following installed and configured:

1. **Terraform** (>= 1.12): [Download Terraform](https://www.terraform.io/downloads.html)
2. **AWS CLI** configured with appropriate credentials: [AWS CLI Installation](https://aws.amazon.com/cli/)
3. **An AWS account** with permissions to create EC2 instances, security groups, and VPCs

### Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd bwa-linux-sandbox
   ```

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Create or Select Workspace**:
   ```bash
   terraform workspace new al23 # Amazon Linux 2023 example
   # or
   terraform workspace select al23 # Amazon Linux 2023 example
   ```

4. **Review the Plan and Deploy the Infrastructure**:
   ```bash
   terraform apply -var-file ./environments/al23.tfvars
   ```

## Accessing Your Instance

There are two common ways to access a sandbox instance: via AWS Systems Manager (SSM) Session Manager or traditional SSH.

#### Using AWS SSM (Session Manager)
- AWS CLI must be configured (AWS CLI v2 is recommended; if using v1 install the Session Manager plugin).
- Open an interactive shell:
    ```bash
    # get the instance id from Terraform outputs (example)
    INSTANCE_ID=$(terraform output -raw instance_id)

    # start an interactive Session Manager session
    aws ssm start-session --target "$INSTANCE_ID"
    ```
- Notes:
    - Session Manager works without an open SSH port and is preferred for improved security.
    - You can also use Session Manager port forwarding if you need to reach private instances over SSH.

#### Using SSH
- Prerequisites:
    - Key pair file (.pem) available locally and correct file permissions (chmod 400).
    - Security group allowing SSH from your IP (see input var docs below).
- Get the public IP from Terraform outputs and connect:
    ```bash
    PUBLIC_IP=$(terraform output -raw public_ip)
    ssh -i path/to/key.pem ec2-user@"$PUBLIC_IP"
    ```
    - Replace ec2-user with the appropriate user for your AMI (for example, ubuntu for Ubuntu AMIs).
- Security reminder: prefer SSM where possible and restrict SSH ingress to known IPs.

Replace <your-region>, path/to/key.pem, and user as appropriate for your environment.


## Cleanup

To destroy the created resources:

```bash
terraform destroy
```

# Terraform Documentation

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.12 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.20.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_iam_instance_profile.bwa_linux_sandbox_profile](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_instance_profile) | resource |
| [aws_iam_role.bwa_linux_sandbox_role](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.bwa_linux_sandbox_ssm_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_instance.bwa_linux_sandbox](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_security_group.bwa_linux_sandbox_sg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_ami.amazon_linux](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_subnet.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnet) | data source |
| [aws_vpc.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/vpc) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_allowed_ssh_public_ips"></a> [allowed\_ssh\_public\_ips](#input\_allowed\_ssh\_public\_ips) | List of allowed public IPs for SSH access | `list(string)` | `[]` | no |
| <a name="input_ami_name_pattern"></a> [ami\_name\_pattern](#input\_ami\_name\_pattern) | AMI name pattern to search for | `string` | `"al2023-ami-*"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | EC2 instance type for the Linux sandbox | `string` | `"t3.micro"` | no |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Name of the AWS key pair for EC2 instance access | `string` | `"direct"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ami_id"></a> [ami\_id](#output\_ami\_id) | AMI ID used for the instance |
| <a name="output_instance_id"></a> [instance\_id](#output\_instance\_id) | ID of the EC2 instance |
| <a name="output_instance_private_ip"></a> [instance\_private\_ip](#output\_instance\_private\_ip) | Private IP address of the EC2 instance |
| <a name="output_instance_profile_name"></a> [instance\_profile\_name](#output\_instance\_profile\_name) | Name of the IAM instance profile attached to the instance |
| <a name="output_instance_public_dns"></a> [instance\_public\_dns](#output\_instance\_public\_dns) | Public DNS name of the EC2 instance |
| <a name="output_instance_public_ip"></a> [instance\_public\_ip](#output\_instance\_public\_ip) | Public IP address of the EC2 instance |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | ID of the security group attached to the instance |
<!-- END_TF_DOCS -->