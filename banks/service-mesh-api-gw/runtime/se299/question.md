# [Post-Deploy Regression] APISIX Upstream Spec: idx (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: idx (apisix)** (`SE299`).

- **Host / File:** `/etc/apisix/upstreams/idx.yaml`
- **Expected baseline:** **`id: idx-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/idx.yaml` without replacing the entire file with a stub.
- Restore **`id: idx-up`** and confirm the configuration parses cleanly.
