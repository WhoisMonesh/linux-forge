# [Post-Deploy Regression] Suricata Alert Rule: docs (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: docs (suricata)** (`ED278`).

- **Host / File:** `/etc/suricata/rules/docs.rules`
- **Expected baseline:** **`Probe docs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/docs.rules` without replacing the entire file with a stub.
- Restore **`Probe docs`** and confirm the configuration parses cleanly.
