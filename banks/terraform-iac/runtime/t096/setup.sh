#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_eks_api.tf
# Terraform production configuration (tf-security-group-eks-contro / t096)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t096"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t096"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_eks_api" {
  name = "sg_eks_api"
  ingress {
    legacy_backend_block
    to_port   = 6443
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
