#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_secretsmanager_secret_db.tf
# Terraform production configuration (terraform-resource-aws-secre / t030)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t030"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t030"
    env        = var.environment
  }
}

LEGACY_RESOURCE_t030 {
  name = "prod/db"
}
EOF
