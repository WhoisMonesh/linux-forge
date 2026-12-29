# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: bak (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: bak (cf)** (`ED195`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/bak.yml`
- **Validation check:** Expects **`bak.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/bak.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
