# [Staging Promotion Blocker] Kong Declarative Route: docs (kong)

Release automation paused promotion for **Kong Declarative Route: docs (kong)** (`SE216`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/docs.yaml`
- **Validation check:** Expects **`name: docs-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/docs.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
