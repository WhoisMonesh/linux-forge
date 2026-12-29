# [Post-Deploy Regression] Systemd .path Unit: git (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: git (path)** (`RH105`).

- **Host / File:** `/etc/systemd/system/watch-git.path`
- **Expected baseline:** **`PathChanged=/opt/watch/git`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-git.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/git`** and confirm the configuration parses cleanly.
