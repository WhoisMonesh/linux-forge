# [Post-Deploy Regression] Systemd .path Unit: fin (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: fin (path)** (`RH099`).

- **Host / File:** `/etc/systemd/system/watch-fin.path`
- **Expected baseline:** **`PathChanged=/opt/watch/fin`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-fin.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/fin`** and confirm the configuration parses cleanly.
