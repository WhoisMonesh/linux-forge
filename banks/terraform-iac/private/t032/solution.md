```bash
grep -n 'LEGACY_RESOURCE_t032' /opt/terraform/resources/google_container_cluster_gke.tf
sed -i 's|LEGACY_RESOURCE_t032|resource "google_container_cluster" "gke"|g' /opt/terraform/resources/google_container_cluster_gke.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/google_container_cluster_gke.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/google_container_cluster_gke.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
