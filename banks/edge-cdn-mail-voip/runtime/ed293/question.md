# [Post-Deploy Regression] Suricata Alert Rule: grpc (suricata)

Following the latest release window, canary verification caught a regression on **Suricata Alert Rule: grpc (suricata)** (`ED293`).

- **Host / File:** `/etc/suricata/rules/grpc.rules`
- **Expected baseline:** **`Probe grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/suricata/rules/grpc.rules` without replacing the entire file with a stub.
- Restore **`Probe grpc`** and confirm the configuration parses cleanly.
