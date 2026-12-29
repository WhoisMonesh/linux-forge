# [Post-Deploy Regression] Suricata Alert Rule: app (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: app (suricata)** (`ED253`).

- **Host / File:** `/etc/suricata/rules/app.rules`
- **Expected baseline:** **`Probe app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/app.rules` without replacing the entire file with a stub.
- Restore **`Probe app`** and confirm the configuration parses cleanly.
