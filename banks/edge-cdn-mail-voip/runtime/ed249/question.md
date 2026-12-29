# [Post-Deploy Regression] Suricata Alert Rule: acct (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: acct (suricata)** (`ED249`).

- **Host / File:** `/etc/suricata/rules/acct.rules`
- **Expected baseline:** **`Probe acct`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/acct.rules` without replacing the entire file with a stub.
- Restore **`Probe acct`** and confirm the configuration parses cleanly.
