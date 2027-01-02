#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_redis_priv.tf
# Terraform production configuration (tf-security-group-private-re / t094)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t094"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t094"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_redis_priv" {
  name = "sg_redis_priv"
  ingress {
    legacy_backend_block
    to_port   = 6379
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
