# [Post-Deploy Regression] Envoy Cluster Config: app (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: app (envoy)** (`SE129`).

- **Host / File:** `/etc/envoy/clusters/app.yaml`
- **Expected baseline:** **`name: app_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/app.yaml` without replacing the entire file with a stub.
- Restore **`name: app_cluster`** and confirm the configuration parses cleanly.
