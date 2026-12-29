# [Staging Promotion Blocker] Suricata Alert Rule: crm (suricata)

Release automation paused promotion for **Suricata Alert Rule: crm (suricata)** (`ED273`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/crm.rules`
- **Validation check:** Expects **`Probe crm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/crm.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
