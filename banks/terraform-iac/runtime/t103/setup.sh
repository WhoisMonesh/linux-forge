#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_grpc_50051.tf
# Terraform production configuration (tf-security-group-grpc-servi / t103)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t103"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t103"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_grpc_50051" {
  name = "sg_grpc_50051"
  ingress {
    legacy_backend_block
    to_port   = 50051
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
