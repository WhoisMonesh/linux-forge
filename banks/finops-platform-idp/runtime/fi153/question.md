# [Post-Deploy Regression] KEDA ScaledObject: dns (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: dns (keda)** (`FI153`).

- **Host / File:** `/opt/idp/keda/dns.yaml`
- **Expected baseline:** **`name: dns-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/dns.yaml` without replacing the entire file with a stub.
- Restore **`name: dns-scale`** and confirm the configuration parses cleanly.
