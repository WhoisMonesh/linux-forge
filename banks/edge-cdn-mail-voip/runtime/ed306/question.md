# [Post-Deploy Regression] Suricata Alert Rule: log (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: log (suricata)** (`ED306`).

- **Host / File:** `/etc/suricata/rules/log.rules`
- **Expected baseline:** **`Probe log`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/log.rules` without replacing the entire file with a stub.
- Restore **`Probe log`** and confirm the configuration parses cleanly.
