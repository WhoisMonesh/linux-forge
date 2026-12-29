# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: auto (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: auto (cf)** (`ED194`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/auto.yml`
- **Validation check:** Expects **`auto.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/auto.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
