# [Post-Deploy Regression] CoreDNS Corefile Block for helix.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for helix.local** (`NW094`).

- **Host / File:** `/etc/coredns/conf.d/helix.corefile`
- **Expected baseline:** **`helix.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/helix.corefile` without replacing the entire file with a stub.
- Restore **`helix.local:53`** and confirm the configuration parses cleanly.
