# [Staging Promotion Blocker] K8s Secret: db-creds

Release automation paused promotion for **K8s Secret: db-creds** (`C063`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/k8s/secret-db-creds.yaml`
- **Validation check:** Expects **`kind: Secret`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/k8s/secret-db-creds.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
