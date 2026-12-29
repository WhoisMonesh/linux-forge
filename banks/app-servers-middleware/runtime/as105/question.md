# [Staging Promotion Blocker] Caddy Reverse Proxy: events (caddy)

Release automation paused promotion for **Caddy Reverse Proxy: events (caddy)** (`AS105`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/caddy/sites/events.caddy`
- **Validation check:** Expects **`8605`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/caddy/sites/events.caddy` in place.
- Re-verify the updated file contents and ensure no stale value remains.
