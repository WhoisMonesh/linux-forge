# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: data (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: data (cf)** (`ED213`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/data.yml`
- **Validation check:** Expects **`data.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/data.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
