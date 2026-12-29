# [Staging Promotion Blocker] Suricata Alert Rule: db (suricata)

Release automation paused promotion for **Suricata Alert Rule: db (suricata)** (`ED276`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/db.rules`
- **Validation check:** Expects **`Probe db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/db.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
