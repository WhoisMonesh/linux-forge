# [Post-Deploy Regression] Systemd .socket Unit: fw (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: fw (socket)** (`RH041`).

- **Host / File:** `/etc/systemd/system/sock-fw.socket`
- **Expected baseline:** **`ListenStream=9440`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-fw.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9440`** and confirm the configuration parses cleanly.
