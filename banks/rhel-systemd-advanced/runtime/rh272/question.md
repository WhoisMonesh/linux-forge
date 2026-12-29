# [Staging Promotion Blocker] udev Device Rule: core (udev)

Release automation paused promotion for **udev Device Rule: core (udev)** (`RH272`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-core.rules`
- **Validation check:** Expects **`ID_SERIAL}=="core"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-core.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
