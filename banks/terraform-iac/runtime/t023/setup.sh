#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_ecr_repository_api.tf
# Terraform production configuration (terraform-resource-aws-ecr-r / t023)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t023"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t023"
    env        = var.environment
  }
}

resource "aws_ecr_repository" "deprecated_old" {
  name = "backend-api"
}
EOF
