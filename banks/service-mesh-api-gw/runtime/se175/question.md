# [Post-Deploy Regression] Envoy Cluster Config: idx (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: idx (envoy)** (`SE175`).

- **Host / File:** `/etc/envoy/clusters/idx.yaml`
- **Expected baseline:** **`name: idx_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/idx.yaml` without replacing the entire file with a stub.
- Restore **`name: idx_cluster`** and confirm the configuration parses cleanly.
