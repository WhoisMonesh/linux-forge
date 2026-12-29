#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/google_container_cluster_gke.tf
# Terraform production configuration (terraform-resource-google-co / t032)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t032"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t032"
    env        = var.environment
  }
}

resource "google_container_cluster" "deprecated_old" {
  name = "prod-gke"
}
EOF
