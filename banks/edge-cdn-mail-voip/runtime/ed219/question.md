# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: evt (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: evt (cf)** (`ED219`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/evt.yml`
- **Validation check:** Expects **`evt.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/evt.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
