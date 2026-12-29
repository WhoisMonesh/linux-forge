#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/google_compute_network_vpc.tf
# Terraform production configuration (terraform-resource-google-co / t031)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t031"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t031"
    env        = var.environment
  }
}

resource "google_compute_network" "deprecated_old" {
  name = "prod-vpc"
}
EOF
