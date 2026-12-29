# [Post-Deploy Regression] Envoy Cluster Config: arch (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: arch (envoy)** (`SE130`).

- **Host / File:** `/etc/envoy/clusters/arch.yaml`
- **Expected baseline:** **`name: arch_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/arch.yaml` without replacing the entire file with a stub.
- Restore **`name: arch_cluster`** and confirm the configuration parses cleanly.
