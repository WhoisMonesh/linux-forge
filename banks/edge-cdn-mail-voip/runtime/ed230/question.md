# [Post-Deploy Regression] Cloudflare Tunnel Ingress: gql (cf)

Following the latest release window, canary verification caught a regression on **Cloudflare Tunnel Ingress: gql (cf)** (`ED230`).

- **Host / File:** `/etc/cloudflared/conf.d/gql.yml`
- **Expected baseline:** **`gql.edge.example.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cloudflared/conf.d/gql.yml` without replacing the entire file with a stub.
- Restore **`gql.edge.example.com`** and confirm the configuration parses cleanly.
