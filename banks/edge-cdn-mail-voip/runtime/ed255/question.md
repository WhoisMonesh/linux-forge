# [Staging Promotion Blocker] Suricata Alert Rule: auth (suricata)

Release automation paused promotion for **Suricata Alert Rule: auth (suricata)** (`ED255`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/auth.rules`
- **Validation check:** Expects **`Probe auth`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/auth.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
