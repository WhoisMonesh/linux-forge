# [Staging Promotion Blocker] Traefik Dynamic Router: feed (traefik)

Release automation paused promotion for **Traefik Dynamic Router: feed (traefik)** (`AS067`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/traefik/dynamic/feed.yml`
- **Validation check:** Expects **`8567`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/traefik/dynamic/feed.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
