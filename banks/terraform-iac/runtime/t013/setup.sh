#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_db_instance_postgres.tf
# Terraform production configuration (terraform-resource-aws-db-in / t013)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t013"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t013"
    env        = var.environment
  }
}

resource "aws_db_instance" "deprecated_old" {
  engine = "postgres"
}
EOF
