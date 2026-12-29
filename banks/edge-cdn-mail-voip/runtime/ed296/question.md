# [Staging Promotion Blocker] Suricata Alert Rule: hook (suricata)

Release automation paused promotion for **Suricata Alert Rule: hook (suricata)** (`ED296`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/hook.rules`
- **Validation check:** Expects **`Probe hook`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/hook.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
