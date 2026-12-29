# [Staging Promotion Blocker] Caddy Reverse Proxy: data (caddy)

Release automation paused promotion for **Caddy Reverse Proxy: data (caddy)** (`AS100`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/caddy/sites/data.caddy`
- **Validation check:** Expects **`8600`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/caddy/sites/data.caddy` in place.
- Re-verify the updated file contents and ensure no stale value remains.
