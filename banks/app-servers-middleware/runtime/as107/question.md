# [Staging Promotion Blocker] Caddy Reverse Proxy: feed (caddy)

Release automation paused promotion for **Caddy Reverse Proxy: feed (caddy)** (`AS107`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/caddy/sites/feed.caddy`
- **Validation check:** Expects **`8607`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/caddy/sites/feed.caddy` in place.
- Re-verify the updated file contents and ensure no stale value remains.
