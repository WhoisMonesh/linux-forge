# [Staging Promotion Blocker] Non-Root Dockerfile for alpine-tools

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Non-Root Dockerfile for alpine-tools** (`C019`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/dockerfiles/alpine-tools/Dockerfile`
- **Validation check:** Expects **`FROM alpine:3.20`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/dockerfiles/alpine-tools/Dockerfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
