# [Post-Deploy Regression] Systemd .path Unit: auto (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: auto (path)** (`RH070`).

- **Host / File:** `/etc/systemd/system/watch-auto.path`
- **Expected baseline:** **`PathChanged=/opt/watch/auto`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-auto.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/auto`** and confirm the configuration parses cleanly.
