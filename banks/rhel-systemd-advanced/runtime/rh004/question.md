# [Post-Deploy Regression] Systemd .socket Unit: api (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: api (socket)** (`RH004`).

- **Host / File:** `/etc/systemd/system/sock-api.socket`
- **Expected baseline:** **`ListenStream=9403`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-api.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9403`** and confirm the configuration parses cleanly.
