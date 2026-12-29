# [Post-Deploy Regression] Cloudflare Tunnel Ingress: cli (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: cli (cf)** (`ED208`).

- **Host / File:** `/etc/cloudflared/conf.d/cli.yml`
- **Expected baseline:** **`cli.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/cli.yml` without replacing the entire file with a stub.
- Restore **`cli.edge.example.com`** and confirm the configuration parses cleanly.
