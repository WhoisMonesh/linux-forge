#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/vpc_cidr.tf
# Terraform production configuration (terraform-variable-vpc-cidr- / t035)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t035"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t035"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "10.10.0.0/16"
}
EOF
