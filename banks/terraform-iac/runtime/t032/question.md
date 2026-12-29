# [Post-Deploy Regression] Terraform Resource: google_container_cluster.gke

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: google_container_cluster.gke** (`T032`).

- **Host / File:** `/opt/terraform/resources/google_container_cluster_gke.tf`
- **Expected baseline:** **`resource "google_container_cluster" "gke"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/google_container_cluster_gke.tf` without replacing the entire file with a stub.
- Restore **`resource "google_container_cluster" "gke"`** and confirm the configuration parses cleanly.
