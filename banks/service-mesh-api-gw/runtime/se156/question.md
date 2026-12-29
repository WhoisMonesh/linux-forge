# [Post-Deploy Regression] Envoy Cluster Config: etl (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: etl (envoy)** (`SE156`).

- **Host / File:** `/etc/envoy/clusters/etl.yaml`
- **Expected baseline:** **`name: etl_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/etl.yaml` without replacing the entire file with a stub.
- Restore **`name: etl_cluster`** and confirm the configuration parses cleanly.
