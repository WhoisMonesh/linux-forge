# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: acct (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: acct (cf)** (`ED187`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/acct.yml`
- **Validation check:** Expects **`acct.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/acct.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
