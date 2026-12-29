# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: hook (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: hook (cf)** (`ED234`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/hook.yml`
- **Validation check:** Expects **`hook.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/hook.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
