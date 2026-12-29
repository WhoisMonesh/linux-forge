# [Staging Promotion Blocker] Backstage Component YAML: file (backstage)

Release automation paused promotion for **Backstage Component YAML: file (backstage)** (`FI036`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/file.yaml`
- **Validation check:** Expects **`owner: team-file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/file.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
