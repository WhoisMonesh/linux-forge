```bash
grep -n 'resource "google_compute_network" "deprecated_old"' /opt/terraform/resources/google_compute_network_vpc.tf
sed -i 's|resource "google_compute_network" "deprecated_old"|resource "google_compute_network" "vpc"|g' /opt/terraform/resources/google_compute_network_vpc.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/google_compute_network_vpc.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/google_compute_network_vpc.tf` contained a drifted/misconfigured value (`resource "google_compute_network" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
