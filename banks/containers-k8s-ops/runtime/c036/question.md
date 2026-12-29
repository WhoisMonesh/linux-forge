# [Staging Promotion Blocker] Compose Stack Definition: harbor-proxy

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Compose Stack Definition: harbor-proxy** (`C036`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/compose/harbor-proxy/docker-compose.yml`
- **Validation check:** Expects **`harbor-proxy:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/compose/harbor-proxy/docker-compose.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
