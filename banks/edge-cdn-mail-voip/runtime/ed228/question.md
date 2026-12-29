# [Post-Deploy Regression] Cloudflare Tunnel Ingress: geo (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: geo (cf)** (`ED228`).

- **Host / File:** `/etc/cloudflared/conf.d/geo.yml`
- **Expected baseline:** **`geo.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/geo.yml` without replacing the entire file with a stub.
- Restore **`geo.edge.example.com`** and confirm the configuration parses cleanly.
