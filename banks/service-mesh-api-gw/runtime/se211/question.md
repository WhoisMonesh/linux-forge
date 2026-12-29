# [Staging Promotion Blocker] Kong Declarative Route: crm (kong)

Release automation paused promotion for **Kong Declarative Route: crm (kong)** (`SE211`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/crm.yaml`
- **Validation check:** Expects **`name: crm-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/crm.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
