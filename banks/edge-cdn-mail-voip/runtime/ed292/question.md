# [Post-Deploy Regression] Suricata Alert Rule: gql (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: gql (suricata)** (`ED292`).

- **Host / File:** `/etc/suricata/rules/gql.rules`
- **Expected baseline:** **`Probe gql`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/gql.rules` without replacing the entire file with a stub.
- Restore **`Probe gql`** and confirm the configuration parses cleanly.
