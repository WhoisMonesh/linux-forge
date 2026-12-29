# [Post-Deploy Regression] Envoy Cluster Config: ing (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: ing (envoy)** (`SE177`).

- **Host / File:** `/etc/envoy/clusters/ing.yaml`
- **Expected baseline:** **`name: ing_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/ing.yaml` without replacing the entire file with a stub.
- Restore **`name: ing_cluster`** and confirm the configuration parses cleanly.
