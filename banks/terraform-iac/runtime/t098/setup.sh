#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_grafana_ui.tf
# Terraform production configuration (tf-security-group-grafana-da / t098)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t098"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t098"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_grafana_ui" {
  name = "sg_grafana_ui"
  ingress {
    legacy_backend_block
    to_port   = 3000
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
