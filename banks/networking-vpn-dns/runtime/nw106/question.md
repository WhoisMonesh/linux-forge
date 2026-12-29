# [Post-Deploy Regression] CoreDNS Corefile Block for matrix.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for matrix.local** (`NW106`).

- **Host / File:** `/etc/coredns/conf.d/matrix.corefile`
- **Expected baseline:** **`matrix.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/matrix.corefile` without replacing the entire file with a stub.
- Restore **`matrix.local:53`** and confirm the configuration parses cleanly.
