# [Post-Deploy Regression] Cloudflare Tunnel Ingress: auth (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: auth (cf)** (`ED193`).

- **Host / File:** `/etc/cloudflared/conf.d/auth.yml`
- **Expected baseline:** **`auth.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/auth.yml` without replacing the entire file with a stub.
- Restore **`auth.edge.example.com`** and confirm the configuration parses cleanly.
