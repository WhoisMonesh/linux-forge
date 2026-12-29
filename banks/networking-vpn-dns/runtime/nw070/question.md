# [Post-Deploy Regression] CoreDNS Corefile Block for atlas.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for atlas.local** (`NW070`).

- **Host / File:** `/etc/coredns/conf.d/atlas.corefile`
- **Expected baseline:** **`atlas.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/atlas.corefile` without replacing the entire file with a stub.
- Restore **`atlas.local:53`** and confirm the configuration parses cleanly.
