#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_postgres_priv.tf
# Terraform production configuration (tf-security-group-private-po / t092)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t092"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t092"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_postgres_priv" {
  name = "sg_postgres_priv"
  ingress {
    legacy_backend_block
    to_port   = 5432
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
