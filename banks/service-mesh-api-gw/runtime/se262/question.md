# [Post-Deploy Regression] APISIX Upstream Spec: bus (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: bus (apisix)** (`SE262`).

- **Host / File:** `/etc/apisix/upstreams/bus.yaml`
- **Expected baseline:** **`id: bus-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/bus.yaml` without replacing the entire file with a stub.
- Restore **`id: bus-up`** and confirm the configuration parses cleanly.
