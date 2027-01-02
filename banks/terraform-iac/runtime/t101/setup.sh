#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_consul_mesh.tf
# Terraform production configuration (tf-security-group-consul-mes / t101)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t101"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t101"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_consul_mesh" {
  name = "sg_consul_mesh"
  ingress {
    legacy_backend_block
    to_port   = 8500
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
