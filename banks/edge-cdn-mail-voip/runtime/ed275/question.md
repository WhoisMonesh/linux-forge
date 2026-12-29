# [Staging Promotion Blocker] Suricata Alert Rule: data (suricata)

Release automation paused promotion for **Suricata Alert Rule: data (suricata)** (`ED275`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/data.rules`
- **Validation check:** Expects **`Probe data`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/data.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
