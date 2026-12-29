# [Staging Promotion Blocker] Backstage Component YAML: cms (backstage)

Release automation paused promotion for **Backstage Component YAML: cms (backstage)** (`FI023`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/cms.yaml`
- **Validation check:** Expects **`owner: team-cms`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/cms.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
