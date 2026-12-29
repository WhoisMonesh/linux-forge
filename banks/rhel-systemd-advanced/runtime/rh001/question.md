# [Post-Deploy Regression] Systemd .socket Unit: acct (socket)

Following the latest release window, canary verification caught a regression on **Systemd .socket Unit: acct (socket)** (`RH001`).

- **Host / File:** `/etc/systemd/system/sock-acct.socket`
- **Expected baseline:** **`ListenStream=9400`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/sock-acct.socket` without replacing the entire file with a stub.
- Restore **`ListenStream=9400`** and confirm the configuration parses cleanly.
