#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_vault_api.tf
# Terraform production configuration (tf-security-group-vault-api- / t100)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t100"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t100"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_vault_api" {
  name = "sg_vault_api"
  ingress {
    legacy_backend_block
    to_port   = 8200
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
