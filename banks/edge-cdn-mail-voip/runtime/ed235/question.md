# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: hr (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: hr (cf)** (`ED235`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/hr.yml`
- **Validation check:** Expects **`hr.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/hr.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
