#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_eks_cluster_core.tf
# Terraform production configuration (terraform-resource-aws-eks-c / t015)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t015"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t015"
    env        = var.environment
  }
}

resource "aws_eks_cluster" "deprecated_old" {
  name = "prod-eks"
}
EOF
