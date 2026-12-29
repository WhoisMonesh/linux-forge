# [Post-Deploy Regression] Systemd .path Unit: flow (path)

Following the latest release window, canary verification caught a regression on **Systemd .path Unit: flow (path)** (`RH101`).

- **Host / File:** `/etc/systemd/system/watch-flow.path`
- **Expected baseline:** **`PathChanged=/opt/watch/flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/watch-flow.path` without replacing the entire file with a stub.
- Restore **`PathChanged=/opt/watch/flow`** and confirm the configuration parses cleanly.
