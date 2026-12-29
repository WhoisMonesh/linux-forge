# [Staging Promotion Blocker] Kong Declarative Route: core (kong)

Release automation paused promotion for **Kong Declarative Route: core (kong)** (`SE210`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/core.yaml`
- **Validation check:** Expects **`name: core-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/core.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
