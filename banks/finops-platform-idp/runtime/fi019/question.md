# [Staging Promotion Blocker] Backstage Component YAML: cert (backstage)

Release automation paused promotion for **Backstage Component YAML: cert (backstage)** (`FI019`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/cert.yaml`
- **Validation check:** Expects **`owner: team-cert`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/cert.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
