#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_loki_push.tf
# Terraform production configuration (tf-security-group-loki-inges / t099)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t099"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t099"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_loki_push" {
  name = "sg_loki_push"
  ingress {
    legacy_backend_block
    to_port   = 3100
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
