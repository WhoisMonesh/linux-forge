#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_dns_53.tf
# Terraform production configuration (tf-security-group-internal-d / t109)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t109"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t109"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_dns_53" {
  name = "sg_dns_53"
  ingress {
    legacy_backend_block
    to_port   = 53
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
