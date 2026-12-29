# [Staging Promotion Blocker] Kong Declarative Route: api (kong)

Release automation paused promotion for **Kong Declarative Route: api (kong)** (`SE190`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/api.yaml`
- **Validation check:** Expects **`name: api-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/api.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
