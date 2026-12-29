# [Post-Deploy Regression] Suricata Alert Rule: evt (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: evt (suricata)** (`ED281`).

- **Host / File:** `/etc/suricata/rules/evt.rules`
- **Expected baseline:** **`Probe evt`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/evt.rules` without replacing the entire file with a stub.
- Restore **`Probe evt`** and confirm the configuration parses cleanly.
