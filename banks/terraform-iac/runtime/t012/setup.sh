#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_logs.tf
# Terraform production configuration (terraform-resource-aws-s3-bu / t012)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t012"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t012"
    env        = var.environment
  }
}

resource "aws_s3_bucket" "deprecated_old" {
  bucket = "prod-alb-logs-lf"
}
EOF
