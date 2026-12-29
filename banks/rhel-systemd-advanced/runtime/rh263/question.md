# [Staging Promotion Blocker] udev Device Rule: cache (udev)

Release automation paused promotion for **udev Device Rule: cache (udev)** (`RH263`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-cache.rules`
- **Validation check:** Expects **`ID_SERIAL}=="cache"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-cache.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
