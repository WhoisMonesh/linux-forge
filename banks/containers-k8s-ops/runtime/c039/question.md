# [Staging Promotion Blocker] Compose Stack Definition: sentry-redis

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Compose Stack Definition: sentry-redis** (`C039`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/compose/sentry-redis/docker-compose.yml`
- **Validation check:** Expects **`sentry-redis:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/compose/sentry-redis/docker-compose.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
