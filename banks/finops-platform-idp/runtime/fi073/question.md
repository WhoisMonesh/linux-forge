# [Staging Promotion Blocker] Crossplane Resource Claim: bill (xplane)

Release automation paused promotion for **Crossplane Resource Claim: bill (xplane)** (`FI073`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/bill.yaml`
- **Validation check:** Expects **`name: bill-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/bill.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
