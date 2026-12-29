# [Post-Deploy Regression] Systemd .socket Unit: boot (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: boot (socket)** (`RH013`).

- **Host / File:** `/etc/systemd/system/sock-boot.socket`
- **Expected baseline:** **`ListenStream=9412`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-boot.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9412`** and confirm the configuration parses cleanly.
