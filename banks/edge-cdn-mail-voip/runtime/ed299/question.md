# [Staging Promotion Blocker] Suricata Alert Rule: idx (suricata)

Release automation paused promotion for **Suricata Alert Rule: idx (suricata)** (`ED299`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/idx.rules`
- **Validation check:** Expects **`Probe idx`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/idx.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
