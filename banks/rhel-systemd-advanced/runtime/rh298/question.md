# [Staging Promotion Blocker] udev Device Rule: iam (udev)

Release automation paused promotion for **udev Device Rule: iam (udev)** (`RH298`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-iam.rules`
- **Validation check:** Expects **`ID_SERIAL}=="iam"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-iam.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
