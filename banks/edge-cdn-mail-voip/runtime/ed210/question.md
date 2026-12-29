# [Post-Deploy Regression] Cloudflare Tunnel Ingress: core (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: core (cf)** (`ED210`).

- **Host / File:** `/etc/cloudflared/conf.d/core.yml`
- **Expected baseline:** **`core.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/core.yml` without replacing the entire file with a stub.
- Restore **`core.edge.example.com`** and confirm the configuration parses cleanly.
