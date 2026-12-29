#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_elasticache_cluster_redis.tf
# Terraform production configuration (terraform-resource-aws-elast / t014)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t014"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t014"
    env        = var.environment
  }
}

resource "aws_elasticache_cluster" "deprecated_old" {
  engine = "redis"
}
EOF
