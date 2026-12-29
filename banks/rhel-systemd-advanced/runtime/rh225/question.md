# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: flow (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: flow (tmpfiles)** (`RH225`).

- **Host / File:** `/etc/tmpfiles.d/flow.conf`
- **Expected baseline:** **`/run/flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/flow.conf` without replacing the entire file with a stub.
- Restore **`/run/flow`** and confirm the configuration parses cleanly.
