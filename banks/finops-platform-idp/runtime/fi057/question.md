# [Staging Promotion Blocker] Backstage Component YAML: kiosk (backstage)

Release automation paused promotion for **Backstage Component YAML: kiosk (backstage)** (`FI057`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/backstage/kiosk.yaml`
- **Validation check:** Expects **`owner: team-kiosk`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/backstage/kiosk.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
