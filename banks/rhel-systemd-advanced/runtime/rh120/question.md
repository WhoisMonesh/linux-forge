# [Post-Deploy Regression] Systemd .path Unit: log (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: log (path)** (`RH120`).

- **Host / File:** `/etc/systemd/system/watch-log.path`
- **Expected baseline:** **`PathChanged=/opt/watch/log`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-log.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/log`** and confirm the configuration parses cleanly.
