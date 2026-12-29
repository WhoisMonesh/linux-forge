# [Post-Deploy Regression] Envoy Cluster Config: mail (envoy)

Following the latest release window, canary verification caught a regression on **Envoy Cluster Config: mail (envoy)** (`SE183`).

- **Host / File:** `/etc/envoy/clusters/mail.yaml`
- **Expected baseline:** **`name: mail_cluster`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/envoy/clusters/mail.yaml` without replacing the entire file with a stub.
- Restore **`name: mail_cluster`** and confirm the configuration parses cleanly.
