# [Post-Deploy Regression] Systemd .path Unit: bak (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: bak (path)** (`RH071`).

- **Host / File:** `/etc/systemd/system/watch-bak.path`
- **Expected baseline:** **`PathChanged=/opt/watch/bak`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-bak.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/bak`** and confirm the configuration parses cleanly.
