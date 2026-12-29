#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/eks
cat <<'EOF' > /opt/terraform/modules/eks/main.tf
# Terraform production configuration (terraform-module-call-eks / t062)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t062"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t062"
    env        = var.environment
  }
}

module "deprecated_mod" {
  source = "./modules/eks"
  env    = var.environment
}
EOF
