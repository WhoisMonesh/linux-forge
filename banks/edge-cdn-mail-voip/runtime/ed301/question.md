# [Post-Deploy Regression] Suricata Alert Rule: ing (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: ing (suricata)** (`ED301`).

- **Host / File:** `/etc/suricata/rules/ing.rules`
- **Expected baseline:** **`Probe ing`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/ing.rules` without replacing the entire file with a stub.
- Restore **`Probe ing`** and confirm the configuration parses cleanly.
