#!/usr/bin/env bash
mkdir -p /opt/terraform/security
cat <<'EOF' > /opt/terraform/security/sg_kafka_priv.tf
# Terraform production configuration (tf-security-group-private-ka / t095)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t095"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t095"
    env        = var.environment
  }
}

resource "aws_security_group" "sg_kafka_priv" {
  name = "sg_kafka_priv"
  ingress {
    legacy_backend_block
    to_port   = 9092
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
EOF
