# [Post-Deploy Regression] Systemd .socket Unit: bus (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: bus (socket)** (`RH014`).

- **Host / File:** `/etc/systemd/system/sock-bus.socket`
- **Expected baseline:** **`ListenStream=9413`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-bus.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9413`** and confirm the configuration parses cleanly.
