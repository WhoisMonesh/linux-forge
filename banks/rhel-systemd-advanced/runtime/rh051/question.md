# [Post-Deploy Regression] Systemd .socket Unit: idx (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: idx (socket)** (`RH051`).

- **Host / File:** `/etc/systemd/system/sock-idx.socket`
- **Expected baseline:** **`ListenStream=9450`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-idx.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9450`** and confirm the configuration parses cleanly.
