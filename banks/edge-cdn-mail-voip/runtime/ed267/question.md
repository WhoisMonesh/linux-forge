# [Post-Deploy Regression] Suricata Alert Rule: cert (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: cert (suricata)** (`ED267`).

- **Host / File:** `/etc/suricata/rules/cert.rules`
- **Expected baseline:** **`Probe cert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/cert.rules` without replacing the entire file with a stub.
- Restore **`Probe cert`** and confirm the configuration parses cleanly.
