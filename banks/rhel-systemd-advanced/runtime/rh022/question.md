# [Post-Deploy Regression] Systemd .socket Unit: cli (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: cli (socket)** (`RH022`).

- **Host / File:** `/etc/systemd/system/sock-cli.socket`
- **Expected baseline:** **`ListenStream=9421`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-cli.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9421`** and confirm the configuration parses cleanly.
