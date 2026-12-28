```bash
grep -n 'LEGACY_RESOURCE_t031' /opt/terraform/resources/google_compute_network_vpc.tf
sed -i 's|LEGACY_RESOURCE_t031|resource "google_compute_network" "vpc"|g' /opt/terraform/resources/google_compute_network_vpc.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/google_compute_network_vpc.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/google_compute_network_vpc.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
