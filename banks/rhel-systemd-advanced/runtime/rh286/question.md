# [Staging Promotion Blocker] udev Device Rule: flag (udev)

Release automation paused promotion for **udev Device Rule: flag (udev)** (`RH286`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-flag.rules`
- **Validation check:** Expects **`ID_SERIAL}=="flag"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-flag.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
