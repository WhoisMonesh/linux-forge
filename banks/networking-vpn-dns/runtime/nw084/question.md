# [Post-Deploy Regression] CoreDNS Corefile Block for ember.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for ember.local** (`NW084`).

- **Host / File:** `/etc/coredns/conf.d/ember.corefile`
- **Expected baseline:** **`ember.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/ember.corefile` without replacing the entire file with a stub.
- Restore **`ember.local:53`** and confirm the configuration parses cleanly.
