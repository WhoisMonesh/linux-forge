# [Staging Promotion Blocker] udev Device Rule: cron (udev)

Release automation paused promotion for **udev Device Rule: cron (udev)** (`RH274`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-cron.rules`
- **Validation check:** Expects **`ID_SERIAL}=="cron"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-cron.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
