# [Post-Deploy Regression] Suricata Alert Rule: flow (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: flow (suricata)** (`ED287`).

- **Host / File:** `/etc/suricata/rules/flow.rules`
- **Expected baseline:** **`Probe flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/flow.rules` without replacing the entire file with a stub.
- Restore **`Probe flow`** and confirm the configuration parses cleanly.
