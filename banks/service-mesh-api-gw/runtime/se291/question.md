# [Post-Deploy Regression] APISIX Upstream Spec: git (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: git (apisix)** (`SE291`).

- **Host / File:** `/etc/apisix/upstreams/git.yaml`
- **Expected baseline:** **`id: git-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/git.yaml` without replacing the entire file with a stub.
- Restore **`id: git-up`** and confirm the configuration parses cleanly.
