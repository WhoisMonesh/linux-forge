```bash
grep -n 'resource "google_container_cluster" "legacy_vpc_v1"' /opt/terraform/resources/google_container_cluster_gke.tf
sed -i 's|resource "google_container_cluster" "legacy_vpc_v1"|resource "google_container_cluster" "gke"|g' /opt/terraform/resources/google_container_cluster_gke.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/google_container_cluster_gke.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/google_container_cluster_gke.tf` contained a drifted/misconfigured value (`resource "google_container_cluster" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
