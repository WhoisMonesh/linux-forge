# [Post-Deploy Regression] Envoy Cluster Config: fin (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: fin (envoy)** (`SE161`).

- **Host / File:** `/etc/envoy/clusters/fin.yaml`
- **Expected baseline:** **`name: fin_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/fin.yaml` without replacing the entire file with a stub.
- Restore **`name: fin_cluster`** and confirm the configuration parses cleanly.
