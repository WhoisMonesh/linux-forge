# [Staging Promotion Blocker] Backstage Component YAML: iam (backstage)

Release automation paused promotion for **Backstage Component YAML: iam (backstage)** (`FI050`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/iam.yaml`
- **Validation check:** Expects **`owner: team-iam`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/iam.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
