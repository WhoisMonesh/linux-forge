# [Staging Promotion Blocker] udev Device Rule: log (udev)

Release automation paused promotion for **udev Device Rule: log (udev)** (`RH306`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-log.rules`
- **Validation check:** Expects **`ID_SERIAL}=="log"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-log.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
