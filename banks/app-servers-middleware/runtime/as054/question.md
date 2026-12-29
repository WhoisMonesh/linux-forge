# [Staging Promotion Blocker] Traefik Dynamic Router: chat (traefik)

Release automation paused promotion for **Traefik Dynamic Router: chat (traefik)** (`AS054`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/traefik/dynamic/chat.yml`
- **Validation check:** Expects **`8554`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/traefik/dynamic/chat.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
