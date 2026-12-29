# [Post-Deploy Regression] Cloudflare Tunnel Ingress: idx (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: idx (cf)** (`ED237`).

- **Host / File:** `/etc/cloudflared/conf.d/idx.yml`
- **Expected baseline:** **`idx.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/idx.yml` without replacing the entire file with a stub.
- Restore **`idx.edge.example.com`** and confirm the configuration parses cleanly.
