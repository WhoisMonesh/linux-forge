# [Post-Deploy Regression] Suricata Alert Rule: img (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: img (suricata)** (`ED300`).

- **Host / File:** `/etc/suricata/rules/img.rules`
- **Expected baseline:** **`Probe img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/img.rules` without replacing the entire file with a stub.
- Restore **`Probe img`** and confirm the configuration parses cleanly.
