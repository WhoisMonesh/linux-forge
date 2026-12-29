# [Post-Deploy Regression] APISIX Upstream Spec: boot (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: boot (apisix)** (`SE261`).

- **Host / File:** `/etc/apisix/upstreams/boot.yaml`
- **Expected baseline:** **`id: boot-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/boot.yaml` without replacing the entire file with a stub.
- Restore **`id: boot-up`** and confirm the configuration parses cleanly.
