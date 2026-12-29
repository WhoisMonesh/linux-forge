# [Post-Deploy Regression] Systemd .path Unit: api (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: api (path)** (`RH066`).

- **Host / File:** `/etc/systemd/system/watch-api.path`
- **Expected baseline:** **`PathChanged=/opt/watch/api`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-api.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/api`** and confirm the configuration parses cleanly.
