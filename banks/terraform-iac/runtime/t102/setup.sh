#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_app_8080.tf
# Terraform production configuration (tf-security-group-backend-ap / t102)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t102"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t102"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_app_8080" {
  name = "sg_app_8080"
  ingress {
    legacy_backend_block
    to_port   = 8080
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
