# [Post-Deploy Regression] CoreDNS Corefile Block for lantern.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for lantern.local** (`NW101`).

- **Host / File:** `/etc/coredns/conf.d/lantern.corefile`
- **Expected baseline:** **`lantern.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/lantern.corefile` without replacing the entire file with a stub.
- Restore **`lantern.local:53`** and confirm the configuration parses cleanly.
