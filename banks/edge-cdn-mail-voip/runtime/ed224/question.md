# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: flag (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: flag (cf)** (`ED224`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/flag.yml`
- **Validation check:** Expects **`flag.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/flag.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
