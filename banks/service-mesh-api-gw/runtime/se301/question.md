# [Post-Deploy Regression] APISIX Upstream Spec: ing (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: ing (apisix)** (`SE301`).

- **Host / File:** `/etc/apisix/upstreams/ing.yaml`
- **Expected baseline:** **`id: ing-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/ing.yaml` without replacing the entire file with a stub.
- Restore **`id: ing-up`** and confirm the configuration parses cleanly.
