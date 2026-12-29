# [Staging Promotion Blocker] SSSD Domain Profile: cms (sssd)

Release automation paused promotion for **SSSD Domain Profile: cms (sssd)** (`IA147`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/cms.conf`
- **Validation check:** Expects **`[domain/cms.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/cms.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
