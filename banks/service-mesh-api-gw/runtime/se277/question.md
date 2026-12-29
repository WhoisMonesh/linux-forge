# [Post-Deploy Regression] APISIX Upstream Spec: dns (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: dns (apisix)** (`SE277`).

- **Host / File:** `/etc/apisix/upstreams/dns.yaml`
- **Expected baseline:** **`id: dns-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/dns.yaml` without replacing the entire file with a stub.
- Restore **`id: dns-up`** and confirm the configuration parses cleanly.
