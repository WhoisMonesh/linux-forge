#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_kms_key_data.tf
# Terraform production configuration (terraform-resource-aws-kms-k / t020)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t020"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t020"
    env        = var.environment
  }
}

resource "aws_kms_key" "deprecated_old" {
  description = "Data KMS key"
}
EOF
