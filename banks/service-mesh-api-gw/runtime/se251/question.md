# [Post-Deploy Regression] APISIX Upstream Spec: alert (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: alert (apisix)** (`SE251`).

- **Host / File:** `/etc/apisix/upstreams/alert.yaml`
- **Expected baseline:** **`id: alert-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/alert.yaml` without replacing the entire file with a stub.
- Restore **`id: alert-up`** and confirm the configuration parses cleanly.
