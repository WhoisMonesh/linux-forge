# [Post-Deploy Regression] CoreDNS Corefile Block for glide.local

Following the latest release window, canary verification caught a regression on **CoreDNS Corefile Block for glide.local** (`NW091`).

- **Host / File:** `/etc/coredns/conf.d/glide.corefile`
- **Expected baseline:** **`glide.local:53`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/coredns/conf.d/glide.corefile` without replacing the entire file with a stub.
- Restore **`glide.local:53`** and confirm the configuration parses cleanly.
