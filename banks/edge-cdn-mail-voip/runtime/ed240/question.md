# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: inv (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: inv (cf)** (`ED240`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/inv.yml`
- **Validation check:** Expects **`inv.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/inv.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
