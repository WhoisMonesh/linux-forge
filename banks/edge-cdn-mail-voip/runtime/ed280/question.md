# [Staging Promotion Blocker] Suricata Alert Rule: etl (suricata)

Release automation paused promotion for **Suricata Alert Rule: etl (suricata)** (`ED280`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/etl.rules`
- **Validation check:** Expects **`Probe etl`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/etl.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
