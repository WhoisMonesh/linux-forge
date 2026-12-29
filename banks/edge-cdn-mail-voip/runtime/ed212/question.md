# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: cron (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: cron (cf)** (`ED212`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/cron.yml`
- **Validation check:** Expects **`cron.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/cron.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
