# [Post-Deploy Regression] APISIX Upstream Spec: mail (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: mail (apisix)** (`SE307`).

- **Host / File:** `/etc/apisix/upstreams/mail.yaml`
- **Expected baseline:** **`id: mail-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/mail.yaml` without replacing the entire file with a stub.
- Restore **`id: mail-up`** and confirm the configuration parses cleanly.
