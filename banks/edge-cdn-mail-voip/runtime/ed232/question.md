# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: gw (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: gw (cf)** (`ED232`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/gw.yml`
- **Validation check:** Expects **`gw.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/gw.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
