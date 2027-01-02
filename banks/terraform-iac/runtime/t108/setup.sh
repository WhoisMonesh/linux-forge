#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_rabbit_5672.tf
# Terraform production configuration (tf-security-group-rabbitmq-a / t108)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t108"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t108"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_rabbit_5672" {
  name = "sg_rabbit_5672"
  ingress {
    legacy_backend_block
    to_port   = 5672
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
