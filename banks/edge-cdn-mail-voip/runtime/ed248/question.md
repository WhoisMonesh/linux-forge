# [Post-Deploy Regression] Cloudflare Tunnel Ingress: meta (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: meta (cf)** (`ED248`).

- **Host / File:** `/etc/cloudflared/conf.d/meta.yml`
- **Expected baseline:** **`meta.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/meta.yml` without replacing the entire file with a stub.
- Restore **`meta.edge.example.com`** and confirm the configuration parses cleanly.
