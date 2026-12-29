# [Post-Deploy Regression] APISIX Upstream Spec: ha (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: ha (apisix)** (`SE295`).

- **Host / File:** `/etc/apisix/upstreams/ha.yaml`
- **Expected baseline:** **`id: ha-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/ha.yaml` without replacing the entire file with a stub.
- Restore **`id: ha-up`** and confirm the configuration parses cleanly.
