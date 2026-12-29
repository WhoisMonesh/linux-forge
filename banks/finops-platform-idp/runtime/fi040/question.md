# [Staging Promotion Blocker] Backstage Component YAML: form (backstage)

Release automation paused promotion for **Backstage Component YAML: form (backstage)** (`FI040`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/form.yaml`
- **Validation check:** Expects **`owner: team-form`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/form.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
