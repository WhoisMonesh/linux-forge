# [Post-Deploy Regression] APISIX Upstream Spec: app (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: app (apisix)** (`SE253`).

- **Host / File:** `/etc/apisix/upstreams/app.yaml`
- **Expected baseline:** **`id: app-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/app.yaml` without replacing the entire file with a stub.
- Restore **`id: app-up`** and confirm the configuration parses cleanly.
