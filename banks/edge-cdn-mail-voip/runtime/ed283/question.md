# [Post-Deploy Regression] Suricata Alert Rule: fed (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: fed (suricata)** (`ED283`).

- **Host / File:** `/etc/suricata/rules/fed.rules`
- **Expected baseline:** **`Probe fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/fed.rules` without replacing the entire file with a stub.
- Restore **`Probe fed`** and confirm the configuration parses cleanly.
