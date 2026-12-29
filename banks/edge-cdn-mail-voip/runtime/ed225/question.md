# [Post-Deploy Regression] Cloudflare Tunnel Ingress: flow (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: flow (cf)** (`ED225`).

- **Host / File:** `/etc/cloudflared/conf.d/flow.yml`
- **Expected baseline:** **`flow.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/flow.yml` without replacing the entire file with a stub.
- Restore **`flow.edge.example.com`** and confirm the configuration parses cleanly.
