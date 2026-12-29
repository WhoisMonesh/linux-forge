# [Post-Deploy Regression] Systemd .socket Unit: inv (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: inv (socket)** (`RH054`).

- **Host / File:** `/etc/systemd/system/sock-inv.socket`
- **Expected baseline:** **`ListenStream=9453`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-inv.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9453`** and confirm the configuration parses cleanly.
