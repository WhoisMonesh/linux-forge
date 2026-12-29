# [Post-Deploy Regression] Envoy Cluster Config: docs (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: docs (envoy)** (`SE154`).

- **Host / File:** `/etc/envoy/clusters/docs.yaml`
- **Expected baseline:** **`name: docs_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/docs.yaml` without replacing the entire file with a stub.
- Restore **`name: docs_cluster`** and confirm the configuration parses cleanly.
