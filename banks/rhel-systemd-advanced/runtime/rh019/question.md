# [Post-Deploy Regression] Systemd .socket Unit: cert (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: cert (socket)** (`RH019`).

- **Host / File:** `/etc/systemd/system/sock-cert.socket`
- **Expected baseline:** **`ListenStream=9418`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-cert.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9418`** and confirm the configuration parses cleanly.
