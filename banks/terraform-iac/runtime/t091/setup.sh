#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_ssh_bastion.tf
# Terraform production configuration (tf-security-group-bastion-re / t091)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t091"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t091"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_ssh_bastion" {
  name = "sg_ssh_bastion"
  ingress {
    legacy_backend_block
    to_port   = 22
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
