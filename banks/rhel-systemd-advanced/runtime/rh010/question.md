# [Post-Deploy Regression] Systemd .socket Unit: batch (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: batch (socket)** (`RH010`).

- **Host / File:** `/etc/systemd/system/sock-batch.socket`
- **Expected baseline:** **`ListenStream=9409`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-batch.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9409`** and confirm the configuration parses cleanly.
