# [Staging Promotion Blocker] Caddy Reverse Proxy: email (caddy)

Release automation paused promotion for **Caddy Reverse Proxy: email (caddy)** (`AS103`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/caddy/sites/email.caddy`
- **Validation check:** Expects **`8603`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/caddy/sites/email.caddy` in place.
- Re-verify the updated file contents and ensure no stale value remains.
