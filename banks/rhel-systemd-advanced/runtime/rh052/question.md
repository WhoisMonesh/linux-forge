# [Post-Deploy Regression] Systemd .socket Unit: img (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: img (socket)** (`RH052`).

- **Host / File:** `/etc/systemd/system/sock-img.socket`
- **Expected baseline:** **`ListenStream=9451`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-img.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9451`** and confirm the configuration parses cleanly.
