#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_iam_role_ci_deploy.tf
# Terraform production configuration (terraform-resource-aws-iam-r / t022)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t022"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t022"
    env        = var.environment
  }
}

resource "aws_iam_role" "deprecated_old" {
  name = "ci-deploy-role"
}
EOF
