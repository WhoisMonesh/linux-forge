# [Post-Deploy Regression] Cloudflare Tunnel Ingress: mesh (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: mesh (cf)** (`ED247`).

- **Host / File:** `/etc/cloudflared/conf.d/mesh.yml`
- **Expected baseline:** **`mesh.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/mesh.yml` without replacing the entire file with a stub.
- Restore **`mesh.edge.example.com`** and confirm the configuration parses cleanly.
