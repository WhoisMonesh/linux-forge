#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_dynamodb_table_locks.tf
# Terraform production configuration (terraform-resource-aws-dynam / t029)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t029"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t029"
    env        = var.environment
  }
}

resource "aws_dynamodb_table" "deprecated_old" {
  name = "terraform-locks"
}
EOF
