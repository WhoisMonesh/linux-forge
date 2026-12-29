# [Staging Promotion Blocker] udev Device Rule: hook (udev)

Release automation paused promotion for **udev Device Rule: hook (udev)** (`RH296`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-hook.rules`
- **Validation check:** Expects **`ID_SERIAL}=="hook"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-hook.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
