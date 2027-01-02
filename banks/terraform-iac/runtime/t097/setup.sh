#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_prom_scrape.tf
# Terraform production configuration (tf-security-group-prometheus / t097)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t097"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t097"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_prom_scrape" {
  name = "sg_prom_scrape"
  ingress {
    legacy_backend_block
    to_port   = 9090
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
