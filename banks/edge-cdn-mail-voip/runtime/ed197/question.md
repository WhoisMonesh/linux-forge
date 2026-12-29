# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: bill (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: bill (cf)** (`ED197`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/bill.yml`
- **Validation check:** Expects **`bill.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/bill.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
