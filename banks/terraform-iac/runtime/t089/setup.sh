#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_https_only.tf
# Terraform production configuration (tf-security-group-https-only / t089)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t089"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t089"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_https_only" {
  name = "sg_https_only"
  ingress {
    legacy_backend_block
    to_port   = 443
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
