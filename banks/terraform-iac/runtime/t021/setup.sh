#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_iam_role_eks_node.tf
# Terraform production configuration (terraform-resource-aws-iam-r / t021)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t021"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t021"
    env        = var.environment
  }
}

resource "aws_iam_role" "deprecated_old" {
  name = "eks-node-role"
}
EOF
