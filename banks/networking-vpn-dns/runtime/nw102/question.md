# [Post-Deploy Regression] CoreDNS Corefile Block for lattice.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for lattice.local** (`NW102`).

- **Host / File:** `/etc/coredns/conf.d/lattice.corefile`
- **Expected baseline:** **`lattice.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/lattice.corefile` without replacing the entire file with a stub.
- Restore **`lattice.local:53`** and confirm the configuration parses cleanly.
