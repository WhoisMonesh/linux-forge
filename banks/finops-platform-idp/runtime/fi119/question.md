# [Staging Promotion Blocker] Crossplane Resource Claim: kiosk (xplane)

Release automation paused promotion for **Crossplane Resource Claim: kiosk (xplane)** (`FI119`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/kiosk.yaml`
- **Validation check:** Expects **`name: kiosk-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/kiosk.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
