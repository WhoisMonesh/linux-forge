# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: crm (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: crm (cf)** (`ED211`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/crm.yml`
- **Validation check:** Expects **`crm.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/crm.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
