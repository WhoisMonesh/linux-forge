# [Staging Promotion Blocker] Suricata Alert Rule: kiosk (suricata)

Release automation paused promotion for **Suricata Alert Rule: kiosk (suricata)** (`ED305`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/kiosk.rules`
- **Validation check:** Expects **`Probe kiosk`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/kiosk.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
