# [Post-Deploy Regression] Systemd .path Unit: batch (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: batch (path)** (`RH072`).

- **Host / File:** `/etc/systemd/system/watch-batch.path`
- **Expected baseline:** **`PathChanged=/opt/watch/batch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-batch.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/batch`** and confirm the configuration parses cleanly.
