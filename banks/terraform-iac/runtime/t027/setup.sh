#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_sqs_queue_jobs.tf
# Terraform production configuration (terraform-resource-aws-sqs-q / t027)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t027"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t027"
    env        = var.environment
  }
}

resource "aws_sqs_queue" "deprecated_old" {
  name = "async-jobs"
}
EOF
