# [Staging Promotion Blocker] Kong Declarative Route: blob (kong)

Release automation paused promotion for **Kong Declarative Route: blob (kong)** (`SE198`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/blob.yaml`
- **Validation check:** Expects **`name: blob-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/blob.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
