# [Post-Deploy Regression] APISIX Upstream Spec: log (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: log (apisix)** (`SE306`).

- **Host / File:** `/etc/apisix/upstreams/log.yaml`
- **Expected baseline:** **`id: log-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/log.yaml` without replacing the entire file with a stub.
- Restore **`id: log-up`** and confirm the configuration parses cleanly.
