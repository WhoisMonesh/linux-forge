```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/google_container_cluster_gke.tf
resource "google_container_cluster" "gke" {
  name = "prod-gke"
}
EOF
```
