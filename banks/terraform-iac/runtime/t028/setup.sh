#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_sns_topic_alerts.tf
# Terraform production configuration (terraform-resource-aws-sns-t / t028)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t028"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t028"
    env        = var.environment
  }
}

resource "aws_sns_topic" "deprecated_old" {
  name = "ops-alerts"
}
EOF
