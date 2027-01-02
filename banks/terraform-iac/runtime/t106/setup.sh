#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_minio_9000.tf
# Terraform production configuration (tf-security-group-minio-obje / t106)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t106"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t106"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_minio_9000" {
  name = "sg_minio_9000"
  ingress {
    legacy_backend_block
    to_port   = 9000
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
