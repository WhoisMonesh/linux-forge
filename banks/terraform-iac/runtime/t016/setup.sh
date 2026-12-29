#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_ecs_cluster_apps.tf
# Terraform production configuration (terraform-resource-aws-ecs-c / t016)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t016"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t016"
    env        = var.environment
  }
}

resource "aws_ecs_cluster" "deprecated_old" {
  name = "prod-ecs"
}
EOF
