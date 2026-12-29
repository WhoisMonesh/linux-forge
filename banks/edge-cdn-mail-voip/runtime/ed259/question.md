# [Staging Promotion Blocker] Suricata Alert Rule: bill (suricata)

Release automation paused promotion for **Suricata Alert Rule: bill (suricata)** (`ED259`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/bill.rules`
- **Validation check:** Expects **`Probe bill`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/bill.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
