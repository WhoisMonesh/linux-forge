# [Post-Deploy Regression] APISIX Upstream Spec: cli (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: cli (apisix)** (`SE270`).

- **Host / File:** `/etc/apisix/upstreams/cli.yaml`
- **Expected baseline:** **`id: cli-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/cli.yaml` without replacing the entire file with a stub.
- Restore **`id: cli-up`** and confirm the configuration parses cleanly.
