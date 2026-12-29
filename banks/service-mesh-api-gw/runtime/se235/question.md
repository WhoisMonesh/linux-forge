# [Staging Promotion Blocker] Kong Declarative Route: hr (kong)

Release automation paused promotion for **Kong Declarative Route: hr (kong)** (`SE235`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/hr.yaml`
- **Validation check:** Expects **`name: hr-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/hr.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
