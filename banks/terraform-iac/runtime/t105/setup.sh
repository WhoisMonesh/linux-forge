#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_otel_4318.tf
# Terraform production configuration (tf-security-group-openteleme / t105)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t105"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t105"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_otel_4318" {
  name = "sg_otel_4318"
  ingress {
    legacy_backend_block
    to_port   = 4318
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
