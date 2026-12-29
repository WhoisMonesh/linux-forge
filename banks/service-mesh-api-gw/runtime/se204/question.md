# [Staging Promotion Blocker] Kong Declarative Route: cdn (kong)

Release automation paused promotion for **Kong Declarative Route: cdn (kong)** (`SE204`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/cdn.yaml`
- **Validation check:** Expects **`name: cdn-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/cdn.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
