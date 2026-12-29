#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_tfstate.tf
# Terraform production configuration (terraform-resource-aws-s3-bu / t011)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t011"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t011"
    env        = var.environment
  }
}

resource "aws_s3_bucket" "deprecated_old" {
  bucket = "org-tfstate-lf"
}
EOF
