#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_elastic_9200.tf
# Terraform production configuration (tf-security-group-elasticsea / t107)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t107"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t107"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_elastic_9200" {
  name = "sg_elastic_9200"
  ingress {
    legacy_backend_block
    to_port   = 9200
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
