# [Post-Deploy Regression] Cloudflare Tunnel Ingress: db (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: db (cf)** (`ED214`).

- **Host / File:** `/etc/cloudflared/conf.d/db.yml`
- **Expected baseline:** **`db.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/db.yml` without replacing the entire file with a stub.
- Restore **`db.edge.example.com`** and confirm the configuration parses cleanly.
