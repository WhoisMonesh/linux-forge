# [Staging Promotion Blocker] Kong Declarative Route: evt (kong)

Release automation paused promotion for **Kong Declarative Route: evt (kong)** (`SE219`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/evt.yaml`
- **Validation check:** Expects **`name: evt-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/evt.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
