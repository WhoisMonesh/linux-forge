# [Post-Deploy Regression] Envoy Cluster Config: hook (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: hook (envoy)** (`SE172`).

- **Host / File:** `/etc/envoy/clusters/hook.yaml`
- **Expected baseline:** **`name: hook_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/hook.yaml` without replacing the entire file with a stub.
- Restore **`name: hook_cluster`** and confirm the configuration parses cleanly.
