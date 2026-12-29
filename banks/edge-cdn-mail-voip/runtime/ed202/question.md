# [Post-Deploy Regression] Cloudflare Tunnel Ingress: calc (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: calc (cf)** (`ED202`).

- **Host / File:** `/etc/cloudflared/conf.d/calc.yml`
- **Expected baseline:** **`calc.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/calc.yml` without replacing the entire file with a stub.
- Restore **`calc.edge.example.com`** and confirm the configuration parses cleanly.
