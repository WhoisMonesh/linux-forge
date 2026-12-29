# [Post-Deploy Regression] Cloudflare Tunnel Ingress: key (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: key (cf)** (`ED242`).

- **Host / File:** `/etc/cloudflared/conf.d/key.yml`
- **Expected baseline:** **`key.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/key.yml` without replacing the entire file with a stub.
- Restore **`key.edge.example.com`** and confirm the configuration parses cleanly.
