# [Post-Deploy Regression] APISIX Upstream Spec: fed (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: fed (apisix)** (`SE283`).

- **Host / File:** `/etc/apisix/upstreams/fed.yaml`
- **Expected baseline:** **`id: fed-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/fed.yaml` without replacing the entire file with a stub.
- Restore **`id: fed-up`** and confirm the configuration parses cleanly.
