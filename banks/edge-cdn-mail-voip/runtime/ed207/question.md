# [Staging Promotion Blocker] Cloudflare Tunnel Ingress: ci (cf)

Release automation paused promotion for **Cloudflare Tunnel Ingress: ci (cf)** (`ED207`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cloudflared/conf.d/ci.yml`
- **Validation check:** Expects **`ci.edge.example.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cloudflared/conf.d/ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
