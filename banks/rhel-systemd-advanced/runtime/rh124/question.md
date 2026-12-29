# [Post-Deploy Regression] Systemd .path Unit: meta (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: meta (path)** (`RH124`).

- **Host / File:** `/etc/systemd/system/watch-meta.path`
- **Expected baseline:** **`PathChanged=/opt/watch/meta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-meta.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/meta`** and confirm the configuration parses cleanly.
