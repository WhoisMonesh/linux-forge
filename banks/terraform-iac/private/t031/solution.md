```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/google_compute_network_vpc.tf
resource "google_compute_network" "vpc" {
  name = "prod-vpc"
}
EOF
```
