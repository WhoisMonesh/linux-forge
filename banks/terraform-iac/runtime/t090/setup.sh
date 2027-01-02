#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_http_redirect.tf
# Terraform production configuration (tf-security-group-http-redir / t090)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t090"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t090"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_http_redirect" {
  name = "sg_http_redirect"
  ingress {
    legacy_backend_block
    to_port   = 80
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
