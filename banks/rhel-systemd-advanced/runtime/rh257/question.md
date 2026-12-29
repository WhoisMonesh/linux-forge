# [Staging Promotion Blocker] udev Device Rule: bak (udev)

Release automation paused promotion for **udev Device Rule: bak (udev)** (`RH257`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-bak.rules`
- **Validation check:** Expects **`ID_SERIAL}=="bak"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-bak.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
