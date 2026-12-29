# [Post-Deploy Regression] APISIX Upstream Spec: db (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: db (apisix)** (`SE276`).

- **Host / File:** `/etc/apisix/upstreams/db.yaml`
- **Expected baseline:** **`id: db-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/db.yaml` without replacing the entire file with a stub.
- Restore **`id: db-up`** and confirm the configuration parses cleanly.
