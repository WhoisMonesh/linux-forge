#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_otel_4317.tf
# Terraform production configuration (tf-security-group-openteleme / t104)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t104"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t104"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_otel_4317" {
  name = "sg_otel_4317"
  ingress {
    legacy_backend_block
    to_port   = 4317
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
