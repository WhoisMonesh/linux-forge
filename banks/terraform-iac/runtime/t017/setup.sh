#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_lb_alb.tf
# Terraform production configuration (terraform-resource-aws-lb-al / t017)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t017"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t017"
    env        = var.environment
  }
}

resource "aws_lb" "deprecated_old" {
  load_balancer_type = "application"
}
EOF
