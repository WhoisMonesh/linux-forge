# [Post-Deploy Regression] CoreDNS Corefile Block for iron.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for iron.local** (`NW096`).

- **Host / File:** `/etc/coredns/conf.d/iron.corefile`
- **Expected baseline:** **`iron.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/iron.corefile` without replacing the entire file with a stub.
- Restore **`iron.local:53`** and confirm the configuration parses cleanly.
