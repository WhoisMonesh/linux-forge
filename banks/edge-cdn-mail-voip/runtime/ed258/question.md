# [Post-Deploy Regression] Suricata Alert Rule: batch (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: batch (suricata)** (`ED258`).

- **Host / File:** `/etc/suricata/rules/batch.rules`
- **Expected baseline:** **`Probe batch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/batch.rules` without replacing the entire file with a stub.
- Restore **`Probe batch`** and confirm the configuration parses cleanly.
