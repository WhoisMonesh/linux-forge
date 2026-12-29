# [Post-Deploy Regression] Cloudflare Tunnel Ingress: job (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: job (cf)** (`ED241`).

- **Host / File:** `/etc/cloudflared/conf.d/job.yml`
- **Expected baseline:** **`job.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/job.yml` without replacing the entire file with a stub.
- Restore **`job.edge.example.com`** and confirm the configuration parses cleanly.
