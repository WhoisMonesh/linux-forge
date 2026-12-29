# [Post-Deploy Regression] Envoy Cluster Config: acct (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: acct (envoy)** (`SE125`).

- **Host / File:** `/etc/envoy/clusters/acct.yaml`
- **Expected baseline:** **`name: acct_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/acct.yaml` without replacing the entire file with a stub.
- Restore **`name: acct_cluster`** and confirm the configuration parses cleanly.
