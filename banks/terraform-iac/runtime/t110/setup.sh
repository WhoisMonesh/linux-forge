#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_ntp_123.tf
# Terraform production configuration (tf-security-group-internal-n / t110)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t110"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t110"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_ntp_123" {
  name = "sg_ntp_123"
  ingress {
    legacy_backend_block
    to_port   = 123
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
