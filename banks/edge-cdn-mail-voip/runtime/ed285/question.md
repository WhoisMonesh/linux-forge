# [Staging Promotion Blocker] Suricata Alert Rule: fin (suricata)

Release automation paused promotion for **Suricata Alert Rule: fin (suricata)** (`ED285`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/fin.rules`
- **Validation check:** Expects **`Probe fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/fin.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
