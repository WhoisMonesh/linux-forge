# [Staging Promotion Blocker] Suricata Alert Rule: cache (suricata)

Release automation paused promotion for **Suricata Alert Rule: cache (suricata)** (`ED263`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/suricata/rules/cache.rules`
- **Validation check:** Expects **`Probe cache`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/suricata/rules/cache.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
