# bwa-linux-sandbox - CoPilot Instructions

This repository contains Terraform configuration files to build a Linux instance for practice / learning.

## Project Context
- Basic terraform project, deploying a linux sandbox instance in AWS.
- Terraform for infrastructure as code.

## Coding Standards
- Follow AWS resource naming conventions, with consistent prefixes for resources.
- Use "Name" tags for all AWS resources.
- Do not add tags to resources that are defined in default_tags in versions.tf.
- Use data sources to reference existing resources where applicable.
- Include comprehensive variable descriptions with type constraints.
- If AWS Terraform resources or configuration blocks accept a `description` argument, suffix a helpful description in this setting with " - Managed by Terraform".
- Add output values for important resource attributes.
