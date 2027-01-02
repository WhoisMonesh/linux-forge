#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/eks_version.tf
# Terraform production configuration (terraform-variable-eks-versi / t045)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t045"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t045"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "1.31"
}
EOF
