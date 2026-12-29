# [Post-Deploy Regression] Systemd .socket Unit: db (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: db (socket)** (`RH028`).

- **Host / File:** `/etc/systemd/system/sock-db.socket`
- **Expected baseline:** **`ListenStream=9427`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-db.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9427`** and confirm the configuration parses cleanly.
