# [Post-Deploy Regression] Suricata Alert Rule: geo (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: geo (suricata)** (`ED290`).

- **Host / File:** `/etc/suricata/rules/geo.rules`
- **Expected baseline:** **`Probe geo`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/geo.rules` without replacing the entire file with a stub.
- Restore **`Probe geo`** and confirm the configuration parses cleanly.
