# [Post-Deploy Regression] Systemd .path Unit: blob (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: blob (path)** (`RH074`).

- **Host / File:** `/etc/systemd/system/watch-blob.path`
- **Expected baseline:** **`PathChanged=/opt/watch/blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-blob.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/blob`** and confirm the configuration parses cleanly.
