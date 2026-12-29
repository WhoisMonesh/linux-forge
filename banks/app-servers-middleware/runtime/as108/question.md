# [Staging Promotion Blocker] Caddy Reverse Proxy: files (caddy)

Release automation paused promotion for **Caddy Reverse Proxy: files (caddy)** (`AS108`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/caddy/sites/files.caddy`
- **Validation check:** Expects **`8608`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/caddy/sites/files.caddy` in place.
- Re-verify the updated file contents and ensure no stale value remains.
