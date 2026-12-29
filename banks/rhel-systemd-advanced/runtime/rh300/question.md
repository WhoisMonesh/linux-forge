# [Staging Promotion Blocker] udev Device Rule: img (udev)

Release automation paused promotion for **udev Device Rule: img (udev)** (`RH300`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-img.rules`
- **Validation check:** Expects **`ID_SERIAL}=="img"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-img.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
